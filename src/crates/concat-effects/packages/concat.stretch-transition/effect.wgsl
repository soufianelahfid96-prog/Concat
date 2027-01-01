// SPDX-License-Identifier: AGPL-3.0-or-later

// Stretch: the outgoing shot is squeezed horizontally into the centre
// line, then the incoming shot stretches back open to full frame.
fn fold_x(x: f32) -> f32 {
    return clamp(abs(x - 2.0 * floor(x * 0.5 + 0.5)), 0.0, 1.0);
}
fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let p = clamp(progress, 0.0, 1.0);
    if (p < 0.5) {
        let squeeze = max(1.0 - 2.0 * p, 0.02);
        let x = fold_x((uv.x - 0.5) / squeeze + 0.5);
        return from_at(vec2<f32>(x, uv.y));
    }
    let open = max(2.0 * p - 1.0, 0.02);
    let x = fold_x((uv.x - 0.5) / open + 0.5);
    return to_at(vec2<f32>(x, uv.y));
}
