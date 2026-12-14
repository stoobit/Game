//
//  Bridge.hpp
//  game
//
//  Created by Till Brügmann on 14.12.26.
//

#pragma once

#include <stdio.h>

#include "State.hpp"
#include "include/core/SkPath.h"

class Bridge {
    
public:
    SkSize size;
    State state;
    
    Bridge(float x);
};
