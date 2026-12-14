//
//  ViewController.h
//  game
//
//  Created by Till Brügmann on 09.12.26.
//

#import <Foundation/Foundation.h>
#import <MetalKit/MetalKit.h>

#import "Bridge.hpp"

@interface SkiaRenderer : NSObject <MTKViewDelegate>

- (nullable instancetype)initWithMTKView:(nonnull MTKView *)view usingBridge:(nonnull Bridge *)bridge;

@end

