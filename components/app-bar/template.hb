@if (computedConfig()?.leftButton && navigationAllowed) { @if (!showBackButton()) { <button class="icon icon-menu" aria-label="menu"></button> {{else}} <button class="icon icon-arrow-left" aria-label="back"></button> }
}
{{#if !navigationAllowed}} <button style="pointer-events: none" aria-hidden="true"></button>
}
<div class="app-bar-content"> @if (computedConfig().logo) { {{#if anchorFeatureEnabled}} <a class="logo" aria-label="Logo"></a> {{else}} <div class="logo" tabindex="0" (keydown.enter)="$event.preventDefault(); onClickLogo($event)" (keydown.space)="$event.preventDefault(); onClickLogo($event)"></div> } } @if (computedConfig()?.title) { <div class="title"></div> }
</div> @if (computedContent()) { @for (item of [contentTrackingKey()]; track item) { }
}
{{#if !domHelper.leanDom && rightButton && navigationAllowed}} <!-- child component placeholder -->
}
{{#if domHelper.leanDom && rightButton && navigationAllowed}} <div class="pxp-button"></div>
}
{{#if !rightButton && navigationAllowed}} <button style="pointer-events: none; display: none"></button>
}
{{#if !navigationAllowed}} <button class="icon icon-close" aria-label="close"></button>
}