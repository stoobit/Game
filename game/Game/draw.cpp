//
//  draw.cpp
//  game
//
//  Created by Till Brügmann on 09.12.26.
//

#include <algorithm>

#include "draw.hpp"
#include "include/core/SkSize.h"

int offsetX = 0;

void draw(SkCanvas* canvas, Bridge* bridge) {
    SkSize& size = bridge->size;
    
    State touch = bridge->state;
    if (!touch.isPressed) offsetX += 1;
    
    
    canvas->clear(SkColorSetRGB(24, 24, 32));
    
    SkPaint paint;
    paint.setAntiAlias(true);
    paint.setColor(SkColorSetRGB(0, 210, 255));
    
    float x = std::clamp(touch.x, 0.0f, size.height()); 
    canvas->drawCircle(x, size.height() / 2 + sin(offsetX * 0.05) * 50, 80, paint);
}
