(define-map credentials
    {
        recipient: principal,
        name: (string-utf8 32),
    }
    { issuer: principal }
)

(define-public (issue-credential
        (recipient principal)
        (cred-name (string-utf8 32))
    )
    (begin
        (map-set credentials {
            recipient: recipient,
            name: cred-name,
        } { issuer: tx-sender }
        )
        (ok true)
    )
)

(define-read-only (has-credential
        (user principal)
        (cred-name (string-utf8 32))
    )
    (is-some (map-get? credentials {
        recipient: user,
        name: cred-name,
    }))
)

(define-read-only (get-issuer
        (user principal)
        (cred-name (string-utf8 32))
    )
    (match (map-get? credentials {
        recipient: user,
        name: cred-name,
    })
        some
        data (ok (get issuer data))
        none (err u404)
    )
)