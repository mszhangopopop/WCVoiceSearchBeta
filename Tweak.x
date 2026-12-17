#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

%hook ChatBotMgr

- (BOOL)isBetaToolsEnabledForFeature:(NSUInteger)feature {
    if (feature == 19) {
        return YES;
    }
    return %orig;
}

%end

static void checkRes(void) {
    id context = [NSClassFromString(@"MMContext") performSelector:@selector(currentContext)];
    id service = [context performSelector:@selector(getService:) withObject:NSClassFromString(@"CBTUDRResCheckService")];
    [service performSelector:@selector(checkClientVersionRes)];
}

%ctor {
    %init;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 3 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
        checkRes();
    });
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
        checkRes();
    }];
}
