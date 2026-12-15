//
//  draw.cpp
//  game
//
//  Created by Till Brügmann on 09.12.26.
//

#include <algorithm>

#include "draw.hpp"
#include "Player.hpp"
#include "include/core/SkSize.h"

int tick = 0;
void draw(SkCanvas* canvas, Bridge* bridge) {
    SkSize& size = bridge->size;
    State& state = bridge->state;
    
    // Background
    canvas->clear(SkColorSetRGB(24, 24, 32));
    
    // Player
    Player::draw(canvas, bridge, tick);
    
    // Tick
    tick += 1;
}
