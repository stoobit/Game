//
//  ViewController.m
//  game
//
//  Created by Till Brügmann on 09.12.26.
//

#import <MetalKit/MetalKit.h>

#import "Bridge.hpp"
#import "SkiaRenderer.h"
#import "ViewController.h"

@interface ViewController ()

@property (nonatomic) Bridge *bridge;
@property (nonatomic, strong) MTKView *mtkView;
@property (nonatomic, strong) SkiaRenderer *renderer;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.mtkView = [[MTKView alloc] initWithFrame:self.view.bounds];
    self.mtkView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    
    [self.view addSubview:self.mtkView];
    
    const CGFloat x = 0.5 * (self.mtkView.drawableSize.width / self.mtkView.contentScaleFactor);
    self.bridge = new Bridge(x);
    
    self.renderer = [[SkiaRenderer alloc] initWithMTKView:self.mtkView usingBridge:self.bridge];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.bridge->state.isPressed = true;
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    UITouch *touch = touches.anyObject;
    CGFloat currentX = [touch locationInView:self.view].x;
    CGFloat previousX = [touch previousLocationInView:self.view].x;

    self.bridge->state.x += (currentX - previousX);
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.bridge->state.isPressed = false;
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.bridge->state.isPressed = false;
}

- (void)dealloc {
    delete _bridge;
    _bridge = nullptr;
}

@end
