//
//  Player.cpp
//  game
//
//  Created by Till Brügmann on 15.12.26.
//

#include "Player.hpp"
#include "Cache.hpp"

float pressedTick = 0;

void Player::draw(SkCanvas* canvas, Bridge* bridge, const int& tick) {
    SkSize& size = bridge->size;
    State& state = bridge->state;

    SkPaint paint;
    paint.setAntiAlias(true);
    paint.setColor(SkColorSetRGB(0, 210, 255));

    constexpr float maxTicks = 40.0f;
    if (state.isPressed) {
        pressedTick = std::min(pressedTick + 1.0f, maxTicks);
    } else {
        pressedTick = std::max(pressedTick - 1.0f, 0.0f);
    }

    float t = pressedTick / maxTicks;
    float maxLift = size.height() * 0.15f;
    float lift = maxLift * (1.0f - std::pow(1.0f - t, 3.0f));

    float x = std::clamp(state.x - (Player::width / 2), 0.0f, size.width() - Player::width);
    float y = (size.height() - Player::height) / 2 - lift;
    
    SkSamplingOptions sampling(SkFilterMode::kLinear, SkMipmapMode::kLinear);

    const SkRect rect = SkRect::MakeXYWH(x, y, Player::width, Player::height);
    const sk_sp<SkImage>& image = state.isPressed ? Cache::floatingCharacter : Cache::fallingCharacter;
    
    canvas->drawImageRect(image, rect, sampling);
}
