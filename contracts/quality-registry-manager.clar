;; Clinical Quality Registry
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-data-var outcome-nonce uint u0)
(define-map outcomes { outcome-id: uint }
    { patient: principal, treatment: (string-utf8 256), effectiveness-score: uint, recorded-at: uint })
(define-public (record-outcome (patient principal) (treatment (string-utf8 256)) (effectiveness-score uint))
    (let ((outcome-id (+ (var-get outcome-nonce) u1)))
        (map-set outcomes { outcome-id: outcome-id }
            { patient: patient, treatment: treatment, effectiveness-score: effectiveness-score, recorded-at: stacks-block-height })
        (var-set outcome-nonce outcome-id)
        (ok outcome-id)))
(define-read-only (get-outcome (outcome-id uint))
    (ok (map-get? outcomes { outcome-id: outcome-id })))
