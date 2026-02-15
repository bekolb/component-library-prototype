<div class="coupon-intro">
    <h1>Coupon</h1>
    <p class="coupon-teaser">Enter your coupon code to redeem</p>
</div>
<div class="coupon-container">
    <form>
        <p class="coupon-code-title">Coupon Code</p>
        <div class="input">
            <input name="couponCode" placeholder="Enter coupon code" />
            <button class="icon icon-delete reset-btn" aria-label="clear" type="button"></button>
        </div>
        <button class="coupon-submit" type="button">
            <span>Activate</span>
        </button>
    </form>
    <div class="coupons">
        <p class="coupon-activated-title">Activated Coupons</p>
        {{#each couponCodes}}
            <div class="activated-coupon">
                <div class="coupon-code">{{this}}</div>
                <div class="coupon-delete" tabindex="0">
                    <span>Remove</span>
                </div>
            </div>
        {{/each}}
    </div>
</div>
