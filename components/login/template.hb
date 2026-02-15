{{#if config}}
    <h1 storefrontTranslate="LOGIN_TITLE"></h1>
    {{#if isRelogin}}
        <p storefrontTranslate="LOGIN_TEASER"></p>
    {{else}}
        <p storefrontTranslate="LOGIN_TEASER_RELOGIN"></p>
    {{/if}}

    <form>
        {{#if isOauth}}
            <div class="input">
                <input
                    name="username"
                    placeholder="{{LOGIN_USERNAME_PLACEHOLDER}}"
                    type="{{config.userInputType}}"
                />
                {{#if username.length}}
                    <i
                        class="icon icon-delete"
                        aria-label="delete"
                    ></i>
                {{/if}}
            </div>
            {{#if config.password}}
                <div class="input">
                    <input
                        type="{{revealPassword}}"
                        name="password"
                        placeholder="{{LOGIN_PASSWORD_PLACEHOLDER}}"
                    />
                    {{#if password.length}}
                        <i
                            class="icon icon-eye"
                        ></i>
                    {{/if}}
                </div>
            {{/if}}
        {{/if}}

        <p storefrontTranslate="LOGIN_HELP"></p>
        <div class="login-actions">
            {{#if config.registerButton}}
                <button
                    class="login-register"
                >
                    <span></span>
                </button>
            {{/if}}
        </div>
    </form>
    <button
        class="login-submit"
        disabled=""
    >
        <span storefrontTranslate="LOGIN_SUBMIT_BUTTON"></span>
        {{#if loading}}
            {{#if domHelper.leanDom}}
                <div class="pxp-spinner button-spinner"></div>
            {{else}}
                <div class="storefront-spinner" class="button-spinner"></div>
            {{/if}}
        {{/if}}
    </button>
{{else if config}}
    <h1 storefrontTranslate="LOGIN_LOGOUT_TITLE"></h1>
    <p storefrontTranslate="LOGIN_LOGOUT_TEASER"></p>
    <form>
        <p storefrontTranslate="LOGIN_LOGOUT_HELP"></p>
        <div class="login-actions">
            {{#if config.logoutButton}}
                <button
                    class="login-logout"
                >
                    <span></span>
                    {{#if loading}}
                        {{#if domHelper.leanDom}}
                            <div class="pxp-spinner button-spinner"></div>
                        {{else}}
                            <div class="storefront-spinner" class="button-spinner"></div>
                        {{/if}}
                    {{/if}}
                </button>
            {{/if}}
        </div>
    </form>
{{/if}}