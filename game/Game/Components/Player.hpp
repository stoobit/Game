//
//  Player.hpp
//  game
//
//  Created by Till Brügmann on 15.12.26.
//

#pragma once

#include <stdio.h>

#include "Bridge.hpp"
#include "include/core/SkCanvas.h"

class Player {
    
public:
    constexpr static float width = 70;
    constexpr static float height = 100;
    
    static void draw(SkCanvas* canvas, Bridge* bridge, const int& tick);
    
};
