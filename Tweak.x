#import <UIKit/UIKit.h>

@interface SBTopAffordanceView : UIView
@end

@interface SBTopAffordanceDotsView : UIView
@end

// 隱藏多工頂部按鈕容器並停用觸控，但保留底部 Dock 拖曳分割畫面與滑動置前功能
%hook SBTopAffordanceView

- (void)didMoveToWindow {
    %orig;
    self.hidden = YES;
    self.alpha = 0.0;
    self.userInteractionEnabled = NO;
}

- (void)layoutSubviews {
    %orig;
    self.hidden = YES;
    self.alpha = 0.0;
    self.userInteractionEnabled = NO;
}

- (void)setHidden:(BOOL)hidden {
    %orig(YES);
}

- (void)setAlpha:(CGFloat)alpha {
    %orig(0.0);
}

%end

// 雙重保險：連同內部三點圓點視圖一併隱藏
%hook SBTopAffordanceDotsView

- (void)layoutSubviews {
    %orig;
    self.hidden = YES;
    self.alpha = 0.0;
}

- (void)setHidden:(BOOL)hidden {
    %orig(YES);
}

%end
