First of all, agreements are whitelisted, since a [[super token|Super Token Overview]] trusts them to provide [[real-time balance|About Real-time Balance]] to their accounts.

The agreement framework consists of functions in the host contract that can only be
called by a whitelisted agreement to:

- call the [[agreement callbacks|About Agreement Life Cycle]] of a [[super app|Super App Overview]],

- perform [[app credit|About App Credit]] accounting,

- [[jail a super app|About App Jail]] if it poses danger to the system or users.

To interact with the agreement, the [[call proxies|About Call Proxies]] of the host contract are used.