#import <Cocoa/Cocoa.h>
#import <Carbon/Carbon.h>

static NSString *identifier(TISInputSourceRef source) {
    if (!source) return nil;
    return (__bridge NSString *)TISGetInputSourceProperty(source, kTISPropertyInputSourceID);
}

static BOOL changeLayout(void) {
    TISInputSourceRef current = TISCopyCurrentKeyboardInputSource();
    if (!current) return NO;
    NSString *before = identifier(current);
    CFRelease(current);

    NSDictionary *filter = @{
        (__bridge NSString *)kTISPropertyInputSourceType: (__bridge NSString *)kTISTypeKeyboardLayout
    };
    NSArray *layouts = CFBridgingRelease(TISCreateInputSourceList((__bridge CFDictionaryRef)filter, false));
    if (layouts.count < 2) return NO;
    for (NSUInteger i = 0; i < layouts.count; i++) {
        if ([before isEqual:identifier((__bridge TISInputSourceRef)layouts[i])]) {
            id next = layouts[(i + 1) % layouts.count];
            return TISSelectInputSource((__bridge TISInputSourceRef)next) == noErr;
        }
    }
    return NO;
}

static BOOL held = NO;
static void update(BOOL down) {
    if (down && !held) {
        @autoreleasepool { changeLayout(); }
    }
    held = down;
}

static CFMachPortRef tap;
static CGEventRef flags(CGEventTapProxy proxy, CGEventType type, CGEventRef event, void *context) {
    if (type == kCGEventTapDisabledByTimeout || type == kCGEventTapDisabledByUserInput) {
        held = NO;
        CGEventTapEnable(tap, true);
    } else if (type == kCGEventFlagsChanged &&
               CGEventGetIntegerValueField(event, kCGKeyboardEventKeycode) == kVK_Function) {
        // Arrow keys can also set the Fn flag. Only react to the actual Fn key.
        update((CGEventGetFlags(event) & kCGEventFlagMaskSecondaryFn) != 0);
    }
    return event;
}

int main(void) {
    @autoreleasepool {
        [NSApplication sharedApplication];
        [NSApp setActivationPolicy:NSApplicationActivationPolicyProhibited];
        tap = CGEventTapCreate(kCGSessionEventTap, kCGHeadInsertEventTap,
                               kCGEventTapOptionListenOnly, CGEventMaskBit(kCGEventFlagsChanged),
                               flags, NULL);
        dispatch_source_t timer = nil;
        if (tap) {
            CFRunLoopSourceRef source = CFMachPortCreateRunLoopSource(NULL, tap, 0);
            CFRunLoopAddSource(CFRunLoopGetMain(), source, kCFRunLoopCommonModes);
            CFRelease(source);
        } else {
            // If a modifier event tap is unavailable, check only the Fn key.
            timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_main_queue());
            dispatch_source_set_timer(timer, DISPATCH_TIME_NOW, 8*NSEC_PER_MSEC, NSEC_PER_MSEC);
            dispatch_source_set_event_handler(timer, ^{
                update(CGEventSourceKeyState(kCGEventSourceStateCombinedSessionState, kVK_Function));
            });
            dispatch_resume(timer);
        }
        [NSApp run];
        if (timer) dispatch_source_cancel(timer);
    }
    return 0;
}
