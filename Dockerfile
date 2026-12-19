FROM rust@sha256:825e59cabe06ced99029c86586ef92dc2635d0165008d78f5abc96641a9ec33c as builder

WORKDIR /usr/src
COPY . .
RUN cargo build --release

FROM rust:slim@sha256:2dcae5f6b8f712a0701afecfd47bffbfed808e1ed79010ef8b0df4e8dd8ee3e7 as runner
WORKDIR /usr/src/app
COPY --from=builder /usr/src/target/release/home-rater ./

CMD ["./home-rater"]