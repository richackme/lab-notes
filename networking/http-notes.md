
HTTP is stateless. What does that mean, and how do cookies work around it?
- HTTP being stateless means each request to the server is not connected to the previous request. There is 
no link between them. So cookies fixes that problem - it allows the browser to create stateful sessions using the 
headers provided in the request. 

Which header does the server use to create a cookie, and which header does the browser use to 
send it back?
- the response header uses the set-cookie header, and the browser sends back the Cookie header

Status code families to memorize: 2xx success · 3xx redirect · 4xx client error 
(401 not logged in, 403 forbidden, 404 not found) · 5xx server error.

-----------------------

The Four Requests Explained (Oauth2.0)


Step / Entry

Who Handles It	What Is Happening

authorize	Identity Provider (IdP)	// The app redirects you here to verify who you are. Because you just entered your credentials (or already have an active IdP session), 
the IdP confirms your identity and responds with a temporary authorization code (or token) via a 302 Redirect pointing back to the app.

callback	Your Web App (Backend)	// Your browser follows the redirect to the app's /callback route, carrying the code from the authorize step (and the state parameter). 
The app's backend validates the code, exchanges it behind the scenes for your user profile/tokens, and tells your browser to save a session cookie before redirecting you to the main site.

The Website 	Your Web App	// Your browser loads the actual application page now that you are authenticated. 
Because your browser automatically attaches the new session cookie created during callback, the server recognizes you and serves your logged-in view.

discover (e.g., .well-known/openid-configuration) //	Identity Provider / Auth SDK	
Often triggered by the app's frontend JavaScript SDK, this fetches a public JSON configuration document from the IdP. It tells the frontend where to find public keys (to verify tokens), token endpoints, or logout URLs.


-------------------


Secure, HttpOnly, and SameSite are the three primary security attributes (flags) that control how a browser protects and sends an HTTP cookie.

Secure 
- Tells the browser to send the cookie only over encrypted HTTPS connections (never plain HTTP).	
- Prevents attackers on the same Wi-Fi or network from intercepting the cookie in transit (Man-in-the-Middle attacks).

HttpOnly	
- Blocks client-side JavaScript (such as document.cookie) from reading or modifying the cookie.	
- Protects sensitive session tokens from being stolen if malicious code runs on the page (Cross-Site Scripting / XSS).

SameSite	
- Controls whether the browser sends the cookie along with requests coming from other websites.	
- Defends against Cross-Site Request Forgery (CSRF), where a malicious site tricks your browser into making unauthorized requests while you're logged in.
