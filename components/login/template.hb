{{#if config}}
    {{#if loggedIn}}
        <h1>Logout</h1>
        <p>You are currently logged in.</p>
        <form>
            <p>Click below to log out.</p>
            <div class="login-actions">
                {{#if config.logoutButton}}
                    <button class="login-logout">
                        <span>Logout</span>
                        {{#if loading}}
                            <div class="pxp-spinner button-spinner"></div>
                        {{/if}}
                    </button>
                {{/if}}
            </div>
        </form>
    {{else}}
        <h1>Login</h1>
        {{#if isRelogin}}
            <p>Please log in again.</p>
        {{else}}
            <p>Please log in to continue.</p>
        {{/if}}

        <form>
            {{#unless isOauth}}
                <div class="input">
                    <input
                        name="username"
                        placeholder="Username"
                        type="{{config.userInputType}}"
                        value="{{username}}"
                    />
                    {{#if username}}
                        <i
                            class="icon icon-delete"
                            aria-label="clear"
                        ></i>
                    {{/if}}
                </div>
                {{#if config.password}}
                    <div class="input">
                        <input
                            type="{{#if revealPassword}}text{{else}}password{{/if}}"
                            name="password"
                            placeholder="Password"
                            value="{{password}}"
                        />
                        {{#if password}}
                            <i class="icon icon-eye"></i>
                        {{/if}}
                    </div>
                {{/if}}
            {{/unless}}

            <p>Need help logging in?</p>
            <div class="login-actions">
                {{#if config.registerButton}}
                    <button class="login-register">
                        <span>Register</span>
                    </button>
                {{/if}}
            </div>
        </form>
        <button class="login-submit">
            <span>Login</span>
            {{#if loading}}
                <div class="pxp-spinner button-spinner"></div>
            {{/if}}
        </button>
    {{/if}}
{{/if}}