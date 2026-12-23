// Package health provides the /healthz endpoint.
package health

import (
	"encoding/json"
	"net/http"
)

// Response is the /healthz payload.
type Response struct {
	Status string `json:"status"`
}

// Handler returns an http.Handler that reports service liveness.
func Handler() http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusOK)
		_ = json.NewEncoder(w).Encode(Response{Status: "ok"})
	})
}
