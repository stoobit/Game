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

@implementation ViewController {
    CGPoint location;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.bridge = new Bridge();
    
    self.mtkView = [[MTKView alloc] initWithFrame:self.view.bounds];
    self.mtkView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    
    [self.view addSubview:self.mtkView];
    self.renderer = [[SkiaRenderer alloc] initWithMTKView:self.mtkView usingBridge:self.bridge];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    UITouch *touch = touches.allObjects[0];
    location = [touch locationInView:self.view];
    
    NSLog(@"%f, %f", location.x, location.y);
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    UITouch *touch = touches.allObjects[0];
    CGPoint l = [touch locationInView:self.view];
    
    NSLog(@"%f", l.x - location.x);
}

@end
