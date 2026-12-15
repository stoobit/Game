//
//  Image.cpp
//  game
//
//  Created by Till Brügmann on 15.12.26.
//

#include "Image.hpp"

#include "include/codec/SkCodec.h"
#include "include/codec/SkPngDecoder.h"

void Image::registerCodecs() {
    SkCodecs::Register(SkPngDecoder::Decoder());
}

sk_sp<SkImage> Image::loadImage(const char *filepath) {
    sk_sp<SkData> data = SkData::MakeFromFileName(filepath);
    if (!data) return nullptr;
    
    return SkImages::DeferredFromEncodedData(data);
}
