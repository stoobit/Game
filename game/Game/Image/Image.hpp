//
//  Image.hpp
//  game
//
//  Created by Till Brügmann on 15.12.26.
//

#pragma once

#include <stdio.h>

#include "include/core/SkData.h"
#include "include/core/SkImage.h"

class Image {

public:
    static void registerCodecs();
    static sk_sp<SkImage> loadImage(const char *filepath);
    
};
