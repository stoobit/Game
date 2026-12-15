//
//  SkiaRenderer.m
//  game
//
//  Created by Till Brügmann on 09.12.26.
//

#include "SkiaRenderer.h"

#include "draw.hpp"
#include "Image.hpp"
#include "Cache.hpp"
#include "Bridge.hpp"

#include "include/core/SkSize.h"
#include "include/core/SkPaint.h"
#include "include/core/SkCanvas.h"
#include "include/core/SkSurface.h"
#include "include/core/SkColorSpace.h"

#include "include/gpu/ganesh/GrDirectContext.h"
#include "include/gpu/ganesh/mtl/GrMtlBackendContext.h"
#include "include/gpu/ganesh/mtl/GrMtlDirectContext.h"
#include "include/gpu/ganesh/mtl/SkSurfaceMetal.h"

@implementation SkiaRenderer {
    
    Bridge *_bridge;
    
    id<MTLDevice> _device;
    id<MTLCommandQueue> _queue;
    
    sk_sp<GrDirectContext> _context;
    
}

- (nullable instancetype)initWithMTKView:(nonnull MTKView *)view usingBridge:(nonnull Bridge *)bridge {
    self = [super init];
    if (!self) return nil;

    _device = MTLCreateSystemDefaultDevice();
    _queue = [_device newCommandQueue];
    _bridge = bridge;

    view.device = _device;
    view.colorPixelFormat = MTLPixelFormatBGRA8Unorm;
    view.framebufferOnly = NO;
    view.sampleCount = 1;
    view.delegate = self;

    GrMtlBackendContext backendContext = {};
    backendContext.fDevice.retain((__bridge const void *)_device);
    backendContext.fQueue.retain((__bridge const void *)_queue);

    _context = GrDirectContexts::MakeMetal(backendContext);
    if (!_context) return nil;
    
    [self loadImages];
    Image::registerCodecs();

    return self;
}

- (void)mtkView:(MTKView *)view drawableSizeWillChange:(CGSize)size {
    
}

- (void)drawInMTKView:(MTKView *)view {
    CGSize size = view.drawableSize;
    if (size.width <= 0 || size.height <= 0) {
        return;
    }

    sk_sp<SkSurface> surface = SkSurfaces::WrapMTKView(_context.get(), (__bridge GrMTLHandle)view, kTopLeft_GrSurfaceOrigin, (int)view.sampleCount, kBGRA_8888_SkColorType, nullptr, nullptr);
    
    if (!surface) return;

    SkCanvas *canvas = surface->getCanvas();
    canvas->save();
    
    CGFloat scale = view.contentScaleFactor;
    canvas->scale(scale, scale);
    
    _bridge->size = SkSize(size.width / scale, size.height / scale);
    
    draw(canvas, _bridge);

    canvas->restore();
    _context->flushAndSubmit();

    id<CAMetalDrawable> drawable = view.currentDrawable;
    if (drawable) {
        id<MTLCommandBuffer> commandBuffer = [_queue commandBuffer];
        
        [commandBuffer presentDrawable:drawable];
        [commandBuffer commit];
    }
}

- (void)loadImages {
    // Falling Character
    NSString *fallingPath = [[NSBundle mainBundle] pathForResource:@"falling" ofType:@"png"];
    if (fallingPath) {
        const char *cPath = fallingPath.UTF8String;
        Cache::fallingCharacter = Image::loadImage(cPath);
    }
    
    // Floating Character
    NSString *floatingPath = [[NSBundle mainBundle] pathForResource:@"floating" ofType:@"png"];
    if (floatingPath) {
        const char *cPath = floatingPath.UTF8String;
        Cache::fallingCharacter = Image::loadImage(cPath);
    }
}

@end
