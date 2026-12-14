# Changelog

## [0.32.3](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.32.2...ort-server-v0.32.3) (2026-12-14)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.110.0 ([5580455](https://github.com/eclipse-apoapsis/helm-charts/commit/55804552b60c87ff1dec1099e175ceda96d935d5))

## [0.32.2](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.32.1...ort-server-v0.32.2) (2026-12-08)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.109.0 ([bcc0b87](https://github.com/eclipse-apoapsis/helm-charts/commit/bcc0b87dc5646d5c37e246eb59c0f6ff68103617))

## [0.32.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.32.0...ort-server-v0.32.1) (2026-12-07)


### Bug Fixes

* Configure the sender of the notifier worker ([701a12b](https://github.com/eclipse-apoapsis/helm-charts/commit/701a12b9e545a0ed24bd4b12a04f6534b12605df))


### Performance Improvements

* Add JVM options for the workers with sensible defaults ([a72f3a5](https://github.com/eclipse-apoapsis/helm-charts/commit/a72f3a5483a8dc8f85be62a9a57201c21aa9a9fb))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.108.0 ([a250772](https://github.com/eclipse-apoapsis/helm-charts/commit/a250772c8831a9ab298a13ca9a5bd13e1a577819))

## [0.32.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.31.0...ort-server-v0.32.0) (2026-12-02)


### Features

* Allow overriding the database pool settings per component ([1db8ffb](https://github.com/eclipse-apoapsis/helm-charts/commit/1db8ffb652c6e657fa963bd42303e86e555b748a))
* Make the JVM options of core, orchestrator, and tasks configurable ([574e581](https://github.com/eclipse-apoapsis/helm-charts/commit/574e58103837fd2c31a81dbb24a09705803751fd))
* Support scheduling options for all components ([1890429](https://github.com/eclipse-apoapsis/helm-charts/commit/1890429c6c6baca2e79be63fa18ef01ff3bee15a))
* Use a fixed-size database pool if only the maximum size is set ([7feb10d](https://github.com/eclipse-apoapsis/helm-charts/commit/7feb10da2ea9a14e70bfc71eea36bdea0ac42928))


### Bug Fixes

* Do not format large numbers in scientific notation ([0a0ca13](https://github.com/eclipse-apoapsis/helm-charts/commit/0a0ca1398de295842af6a7bf9a12e1cf816e25c0))


### Performance Improvements

* Tune the JVM and resource defaults of core and orchestrator ([667b151](https://github.com/eclipse-apoapsis/helm-charts/commit/667b151a2dd83824d6fe5946da0c33cc906629bc))

## [0.31.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.30.0...ort-server-v0.31.0) (2026-11-27)


### Features

* Make the rate limits of core configurable ([6f7267a](https://github.com/eclipse-apoapsis/helm-charts/commit/6f7267a1f1a0f9d508aea0a420e0c53d0406b849))
* Make the trusted proxies of core configurable ([d7f84a9](https://github.com/eclipse-apoapsis/helm-charts/commit/d7f84a90f558f505820134e2ddf7f8179787f5a0))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.107.0 ([19a059c](https://github.com/eclipse-apoapsis/helm-charts/commit/19a059c894154d89f5865ea98fa292e0dd91da5b))

## [0.30.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.29.1...ort-server-v0.30.0) (2026-11-26)


### Features

* Support root path for the Scaleway secrets provider ([c0e2415](https://github.com/eclipse-apoapsis/helm-charts/commit/c0e2415bb617fbdb5bdbcbf8ca1cdf59b672e265))


### Bug Fixes

* Configure the file archive storage for core ([6b7cc12](https://github.com/eclipse-apoapsis/helm-charts/commit/6b7cc1299967ea93bbd6800f828060c6ed0dca55))
* Use the correct env var names for the Azure storage account ([c6fb094](https://github.com/eclipse-apoapsis/helm-charts/commit/c6fb094d2249ed3299e1008dcd32ffe23f61d3d4))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.106.0 ([70c714e](https://github.com/eclipse-apoapsis/helm-charts/commit/70c714eb073e9005441a6e48f573657b994e5c32))

## [0.29.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.29.0...ort-server-v0.29.1) (2026-11-19)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.105.0 ([0728e4f](https://github.com/eclipse-apoapsis/helm-charts/commit/0728e4fdf7390f10284455cbe451e74d02a540c5))

## [0.29.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.28.0...ort-server-v0.29.0) (2026-11-13)


### Features

* Do not retry failed maintenance tasks ([501b17d](https://github.com/eclipse-apoapsis/helm-charts/commit/501b17d6211e5db19b730fa8ea8a44816c560dcd))
* Fall back to the log as termination message of failed tasks ([45fa0a0](https://github.com/eclipse-apoapsis/helm-charts/commit/45fa0a037924f64fe5dcb87d5122f431f8ab5cd5))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.104.0 ([f1d93a9](https://github.com/eclipse-apoapsis/helm-charts/commit/f1d93a9b82f36318c8f115d23d03ad6497a613ff))

## [0.28.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.27.0...ort-server-v0.28.0) (2026-11-12)


### Features

* Add `delete-unused-projections` task ([699dff3](https://github.com/eclipse-apoapsis/helm-charts/commit/699dff385acb7713415b1ae42c9cd79036ea97e3))
* Make the projection build options of core configurable ([f9d7874](https://github.com/eclipse-apoapsis/helm-charts/commit/f9d7874283f4251e112a6bf5e4842c6ff98b996b))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.103.0 ([e997916](https://github.com/eclipse-apoapsis/helm-charts/commit/e997916d722ae762cccb52c3d24f081b50b9da97))


### Documentation

* Document the remaining options of the ort-server chart ([887a9f6](https://github.com/eclipse-apoapsis/helm-charts/commit/887a9f6d174370a08d7c064d1049cf72142ca8f0))

## [0.27.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.26.3...ort-server-v0.27.0) (2026-11-11)


### Features

* Add `sync-keycloak-users` task ([23de73a](https://github.com/eclipse-apoapsis/helm-charts/commit/23de73ac6a2651d0ef6823b413dfca57cc35b315))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.102.0 ([b0f82a2](https://github.com/eclipse-apoapsis/helm-charts/commit/b0f82a2b3ef95f5e385b346a255920856b91dba9))

## [0.26.3](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.26.2...ort-server-v0.26.3) (2026-11-10)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.100.0 ([59c9cc1](https://github.com/eclipse-apoapsis/helm-charts/commit/59c9cc19b02a4cbce39ae63dd487b0606f24b7fa))

## [0.26.2](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.26.1...ort-server-v0.26.2) (2026-11-06)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.99.1 ([af805fb](https://github.com/eclipse-apoapsis/helm-charts/commit/af805fb890364e234536995573aebcb4441c0384))

## [0.26.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.26.0...ort-server-v0.26.1) (2026-11-04)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.99.0 ([5aa3147](https://github.com/eclipse-apoapsis/helm-charts/commit/5aa3147be12e6f718e8fbf4db581e513a781a9c8))

## [0.26.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.25.1...ort-server-v0.26.0) (2026-11-03)


### Features

* Make the analysis container command configurable ([d3d6b18](https://github.com/eclipse-apoapsis/helm-charts/commit/d3d6b18069d29fee1ce982b08ddcb01dcceb522c))


### Documentation

* Clarify that `extraEnv` must not override chart variables ([fed9a9a](https://github.com/eclipse-apoapsis/helm-charts/commit/fed9a9a4409fe9dcb114fc4994ffb9418e629d82))

## [0.25.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.25.0...ort-server-v0.25.1) (2026-10-28)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.98.0 ([2c44b9e](https://github.com/eclipse-apoapsis/helm-charts/commit/2c44b9e9c526bbc16b90d474d8d4c3c169143fe5))

## [0.25.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.24.5...ort-server-v0.25.0) (2026-10-22)


### Features

* Add support for analyzer phases ([cf7a9a5](https://github.com/eclipse-apoapsis/helm-charts/commit/cf7a9a5a953240ca31c015b599e8752001fc8e29))

## [0.24.5](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.24.4...ort-server-v0.24.5) (2026-10-21)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.97.0 ([385d0be](https://github.com/eclipse-apoapsis/helm-charts/commit/385d0bec1234be7ca493e0c8f5324ac37dcc5dea))

## [0.24.4](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.24.3...ort-server-v0.24.4) (2026-10-16)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.96.0 ([2c02662](https://github.com/eclipse-apoapsis/helm-charts/commit/2c026622902ccbad9dbbb836278445dc163a913c))


### Documentation

* Update description of `mountEmptyDirs` and `mountPvcs` ([015f95a](https://github.com/eclipse-apoapsis/helm-charts/commit/015f95a9e20276e91538670f88f7859d1c929c6c))

## [0.24.3](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.24.2...ort-server-v0.24.3) (2026-10-09)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.95.0 ([5bf9960](https://github.com/eclipse-apoapsis/helm-charts/commit/5bf9960cb31a56a2f80273ee5bf70bb303d1ffb2))

## [0.24.2](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.24.1...ort-server-v0.24.2) (2026-09-30)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.94.0 ([26d04d9](https://github.com/eclipse-apoapsis/helm-charts/commit/26d04d9402d92c36da3e3e358cd62d26de37cb46))

## [0.24.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.24.0...ort-server-v0.24.1) (2026-09-23)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.93.0 ([1bddfa9](https://github.com/eclipse-apoapsis/helm-charts/commit/1bddfa99278d87839d31c8861e93511da6a6d4c9))

## [0.24.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.23.0...ort-server-v0.24.0) (2026-09-17)


### Features

* Configure config file provider for core ([3925408](https://github.com/eclipse-apoapsis/helm-charts/commit/3925408dc0f325123c95a4ad7cf7abe26b06cdc1))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.92.0 ([c82e9b6](https://github.com/eclipse-apoapsis/helm-charts/commit/c82e9b6078b683a73287db7295ac9d2a2bd2369a))

## [0.23.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.22.0...ort-server-v0.23.0) (2026-09-11)


### Features

* add support for existing Kubernetes secrets ([aa10715](https://github.com/eclipse-apoapsis/helm-charts/commit/aa10715192472815b311b4c0db9e1b51a0b745bb))

## [0.22.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.21.10...ort-server-v0.22.0) (2026-09-09)


### Features

* Add options to configure the CLI authentication ([bb17b37](https://github.com/eclipse-apoapsis/helm-charts/commit/bb17b377caa777b80c56c164fb8422101241cf41))

## [0.21.10](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.21.9...ort-server-v0.21.10) (2026-09-07)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.91.0 ([5aa983d](https://github.com/eclipse-apoapsis/helm-charts/commit/5aa983d126974dde0213da717162448593757cc2))

## [0.21.9](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.21.8...ort-server-v0.21.9) (2026-09-02)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.90.0 ([f26e012](https://github.com/eclipse-apoapsis/helm-charts/commit/f26e0127e33073d6a187731f52a91803f43324ae))

## [0.21.8](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.21.7...ort-server-v0.21.8) (2026-08-26)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.89.0 ([dca8b88](https://github.com/eclipse-apoapsis/helm-charts/commit/dca8b880ff82485a6c4799a40c734ce434f29581))

## [0.21.7](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.21.6...ort-server-v0.21.7) (2026-08-19)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.88.0 ([ee47e3b](https://github.com/eclipse-apoapsis/helm-charts/commit/ee47e3b8f417f66526f65b59767ce5d720dc25b0))

## [0.21.6](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.21.5...ort-server-v0.21.6) (2026-08-14)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.87.0 ([b74294e](https://github.com/eclipse-apoapsis/helm-charts/commit/b74294e5b36ac385c334fe4a148aab2a97f41907))

## [0.21.5](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.21.4...ort-server-v0.21.5) (2026-08-12)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.86.0 ([b8070bd](https://github.com/eclipse-apoapsis/helm-charts/commit/b8070bdea4cb79d0d173f739f6931cfc9a363bb3))

## [0.21.4](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.21.3...ort-server-v0.21.4) (2026-08-10)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.85.0 ([8c1069a](https://github.com/eclipse-apoapsis/helm-charts/commit/8c1069a77434a88f6dcb69c14524aa481e447154))

## [0.21.3](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.21.2...ort-server-v0.21.3) (2026-08-05)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.83.0 ([c7b1355](https://github.com/eclipse-apoapsis/helm-charts/commit/c7b13559e931451165b9679baf301596062fe672))
* update dependency eclipse-apoapsis/ort-server to v0.84.0 ([5b459aa](https://github.com/eclipse-apoapsis/helm-charts/commit/5b459aa21ad449ebfebbb8f50e75c226eff9d693))

## [0.21.2](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.21.1...ort-server-v0.21.2) (2026-07-29)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.81.0 ([98a4ddd](https://github.com/eclipse-apoapsis/helm-charts/commit/98a4dddf108fa3827b209fcd63ac9419991a4d91))
* update dependency eclipse-apoapsis/ort-server to v0.82.0 ([9e5f1ce](https://github.com/eclipse-apoapsis/helm-charts/commit/9e5f1ce17ea082588145a07f48f8b9f236d876ca))
* update dependency eclipse-apoapsis/ort-server to v0.82.1 ([25e08c0](https://github.com/eclipse-apoapsis/helm-charts/commit/25e08c06e0463926e51baf965924ecdfd683e0e1))

## [0.21.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.21.0...ort-server-v0.21.1) (2026-07-15)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.80.1 ([4da5597](https://github.com/eclipse-apoapsis/helm-charts/commit/4da5597dcd4a4943dc9dfd4e1d5e5a12127cbbf9))

## [0.21.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.20.2...ort-server-v0.21.0) (2026-07-13)


### Features

* Add liveness and readiness probes for orchestrator deployment ([c7017b7](https://github.com/eclipse-apoapsis/helm-charts/commit/c7017b772708b587673b606d252ccd2edc77602d))
* Add liveness and readiness probes for UI deployment ([58c1999](https://github.com/eclipse-apoapsis/helm-charts/commit/58c19999161f0ae242e8f6900eb4ac2536be721b))
* Add readiness probe for core deployment ([48aa8d3](https://github.com/eclipse-apoapsis/helm-charts/commit/48aa8d3fe570dc9869606b9f01ccff188aac86ec))

## [0.20.2](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.20.1...ort-server-v0.20.2) (2026-07-10)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.80.0 ([52c12f4](https://github.com/eclipse-apoapsis/helm-charts/commit/52c12f48f98bce92a786b6b4e46a035b2f5705db))

## [0.20.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.20.0...ort-server-v0.20.1) (2026-07-07)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.78.0 ([6357a7f](https://github.com/eclipse-apoapsis/helm-charts/commit/6357a7f77721e7c4affddc77096a6bcd04981835))
* update dependency eclipse-apoapsis/ort-server to v0.79.0 ([76ec925](https://github.com/eclipse-apoapsis/helm-charts/commit/76ec92524e8079a9a94fa5586216e68a2a72df67))

## [0.20.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.19.7...ort-server-v0.20.0) (2026-06-24)


### Features

* Add missing database configuration options ([735a6bd](https://github.com/eclipse-apoapsis/helm-charts/commit/735a6bd6e360c0530e7f4c64d49ad5862f8317f4))
* Add new options for Elasticsearch ([c7f5445](https://github.com/eclipse-apoapsis/helm-charts/commit/c7f5445b335843cbce14c763c8001a3e9f4ad45d))


### Bug Fixes

* Omit optional `logFileService` options if not set ([755b99c](https://github.com/eclipse-apoapsis/helm-charts/commit/755b99c8b95633f560677f89ec2e4f6dc11b6eca))

## [0.19.7](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.19.6...ort-server-v0.19.7) (2026-06-24)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.77.0 ([7f54718](https://github.com/eclipse-apoapsis/helm-charts/commit/7f5471839cc686b5d10ed4bdd8b52a63672ecf6f))

## [0.19.6](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.19.5...ort-server-v0.19.6) (2026-06-22)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.76.0 ([7764e68](https://github.com/eclipse-apoapsis/helm-charts/commit/7764e684e074686fc43aba158d3cf12840fcfe45))

## [0.19.5](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.19.4...ort-server-v0.19.5) (2026-06-17)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.75.0 ([d94b4a3](https://github.com/eclipse-apoapsis/helm-charts/commit/d94b4a3bf4a9311deceaa1d910937b1cb57ccc06))

## [0.19.4](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.19.3...ort-server-v0.19.4) (2026-06-11)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.74.0 ([0a87d0c](https://github.com/eclipse-apoapsis/helm-charts/commit/0a87d0c8dd69495cf2535b2896043cddce2985c6))

## [0.19.3](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.19.2...ort-server-v0.19.3) (2026-06-10)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.73.0 ([1939ab4](https://github.com/eclipse-apoapsis/helm-charts/commit/1939ab455f1a9e400675e72b9b305b0d87a81ac3))

## [0.19.2](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.19.1...ort-server-v0.19.2) (2026-06-08)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.72.0 ([02f12db](https://github.com/eclipse-apoapsis/helm-charts/commit/02f12db826fa3eac51e639a294f7726923be3944))

## [0.19.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.19.0...ort-server-v0.19.1) (2026-06-04)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.71.0 ([30380cc](https://github.com/eclipse-apoapsis/helm-charts/commit/30380ccff69140174438f50456a313600310b3b9))

## [0.19.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.18.2...ort-server-v0.19.0) (2026-06-01)


### Features

* Add support for the Elasticsearch log file service ([05feae4](https://github.com/eclipse-apoapsis/helm-charts/commit/05feae42213cfeeb7badad1dbb439d42ca9adeed))

## [0.18.2](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.18.1...ort-server-v0.18.2) (2026-05-29)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.70.0 ([7bd02de](https://github.com/eclipse-apoapsis/helm-charts/commit/7bd02de9689b56ceb921a65aca8c434d40c138c0))

## [0.18.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.18.0...ort-server-v0.18.1) (2026-05-27)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.69.0 ([3d61643](https://github.com/eclipse-apoapsis/helm-charts/commit/3d61643c7b03998e1d1b73f02f889b2775351ce0))

## [0.18.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.17.0...ort-server-v0.18.0) (2026-05-26)


### Features

* add logFileService - loki integration ([4cf450e](https://github.com/eclipse-apoapsis/helm-charts/commit/4cf450e882f28d9a24348752ea025a26d6c0b0f2))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.68.0 ([4d4a730](https://github.com/eclipse-apoapsis/helm-charts/commit/4d4a7305f3f017e486f9646ad6f32cfca711f97e))

## [0.17.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.16.2...ort-server-v0.17.0) (2026-05-21)


### Features

* add deployment strategy ([a82f8c3](https://github.com/eclipse-apoapsis/helm-charts/commit/a82f8c35d9fd50629991cee524bd94efa5a30fce))
* **ort-server:** Support pod security context overrides for core ([eb57feb](https://github.com/eclipse-apoapsis/helm-charts/commit/eb57febb149f887ad5eeb2681d8e0bb87eeaea51))


### Bug Fixes

* Add missing permissions to tasks service account ([37b795f](https://github.com/eclipse-apoapsis/helm-charts/commit/37b795f8695d42cc558f1af78e863d128cbb66e5))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.67.0 ([0a7a3a3](https://github.com/eclipse-apoapsis/helm-charts/commit/0a7a3a3465e8fe247fddcb4f81fd7adbd3113f2c))
* update dependency eclipse-apoapsis/ort-server to v0.67.1 ([631a4a4](https://github.com/eclipse-apoapsis/helm-charts/commit/631a4a40bf17b39257a805d67878ae0db5c06ea9))

## [0.16.2](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.16.1...ort-server-v0.16.2) (2026-05-14)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.65.0 ([d952622](https://github.com/eclipse-apoapsis/helm-charts/commit/d952622a5c84ac521e95f272b8810b2a61bcdc30))
* update dependency eclipse-apoapsis/ort-server to v0.66.0 ([5d0b6e0](https://github.com/eclipse-apoapsis/helm-charts/commit/5d0b6e0009310c1f2465109ae780f21e700562d2))

## [0.16.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.16.0...ort-server-v0.16.1) (2026-05-11)


### Bug Fixes

* Remove an excess `end` ([2f0e884](https://github.com/eclipse-apoapsis/helm-charts/commit/2f0e8846620c6889436ffea35960a702389caaad))

## [0.16.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.15.1...ort-server-v0.16.0) (2026-05-07)


### Features

* Support the new `forcePathStyle` option for S3 ([c2f0cdd](https://github.com/eclipse-apoapsis/helm-charts/commit/c2f0cdd599b512c527dc429478136b16683d8315))


### Bug Fixes

* custom cpu request/limit for workers ([738bac2](https://github.com/eclipse-apoapsis/helm-charts/commit/738bac2c3c6cb6056003048eea22919843712a1f))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.64.0 ([d6580b0](https://github.com/eclipse-apoapsis/helm-charts/commit/d6580b05aa595fcf05fa1fe1a75a0b666837b350))

## [0.15.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.15.0...ort-server-v0.15.1) (2026-04-29)


### Bug Fixes

* **release-please:** URL encode the dash after the version ([7483add](https://github.com/eclipse-apoapsis/helm-charts/commit/7483add30f237b9473cb47a754e355ca75c75881))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.63.0 ([061e5a2](https://github.com/eclipse-apoapsis/helm-charts/commit/061e5a2fc37eec641e6327e279a150fb749c6217))


### Documentation

* Add most of the missing docs for config options ([a622187](https://github.com/eclipse-apoapsis/helm-charts/commit/a6221878f1a5237f6581ae025ce429cf2d8dd3ff))
* Generate docs for ort-server using helm-docs ([6e99115](https://github.com/eclipse-apoapsis/helm-charts/commit/6e9911553a2b53368f86ab3ef2dfe72669196ee7))
* Show badges on a single line again ([5fe7044](https://github.com/eclipse-apoapsis/helm-charts/commit/5fe70448832dff64aa484c01d45da49308017c70))

## [0.15.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.14.0...ort-server-v0.15.0) (2026-04-27)


### Features

* Add support for setting the Vault request timeout ([1e28b01](https://github.com/eclipse-apoapsis/helm-charts/commit/1e28b0167be0bf0bac7385f48a1aab17f1d3d360))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.60.1 ([a9d8fea](https://github.com/eclipse-apoapsis/helm-charts/commit/a9d8fea01240de8ca5f1afd4df6cd7ebe36d86c3))
* update dependency eclipse-apoapsis/ort-server to v0.60.2 ([525d816](https://github.com/eclipse-apoapsis/helm-charts/commit/525d816e6342c43081911c90df839f07ae2d609e))
* update dependency eclipse-apoapsis/ort-server to v0.61.0 ([8beea7d](https://github.com/eclipse-apoapsis/helm-charts/commit/8beea7d33e65f63d3045d9a679edc3ad607eae19))


### Documentation

* Add docs for the worker memory settings ([8592f93](https://github.com/eclipse-apoapsis/helm-charts/commit/8592f93e2549bf4245ef610ea97915f5e44341d7))

## [0.14.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.13.0...ort-server-v0.14.0) (2026-04-14)


### Features

* Support setting CPU requests and limits for worker pods ([4733dbc](https://github.com/eclipse-apoapsis/helm-charts/commit/4733dbc86708766b14b79251a27ca32a146278f9))

## [0.13.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.12.0...ort-server-v0.13.0) (2026-04-13)


### Features

* Add support for mounting empty dirs into worker pods ([7aba205](https://github.com/eclipse-apoapsis/helm-charts/commit/7aba205453e59bec3d83d1b32b878cdef323aad4))
* Add support for mounting secrets into worker pods ([a5252f9](https://github.com/eclipse-apoapsis/helm-charts/commit/a5252f99ae1841f2b49942b2c2d0fe7327af10b0))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.60.0 ([e0c4f98](https://github.com/eclipse-apoapsis/helm-charts/commit/e0c4f9866a296cf40c9382dc686f1fe91ec27fec))


### Documentation

* Document the `mountPvcs` options for workers ([d874c8b](https://github.com/eclipse-apoapsis/helm-charts/commit/d874c8bfca23118a2b9c4fca2cf4e23477385f96))

## [0.12.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.11.0...ort-server-v0.12.0) (2026-04-01)


### Features

* Add the common and pod labels also to worker pods ([7214d56](https://github.com/eclipse-apoapsis/helm-charts/commit/7214d5633f913d6c6e216b3e6f49befca9fc7ac6))


### Bug Fixes

* Prevent mutation of .Values.commonLabels in ortserver.labels ([0581c45](https://github.com/eclipse-apoapsis/helm-charts/commit/0581c45bf033410be0a140934dcec2c00365ebcd))

## [0.11.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.10.0...ort-server-v0.11.0) (2026-04-01)


### Features

* Make the user ID for the Kubernetes transport configurable ([0d532cc](https://github.com/eclipse-apoapsis/helm-charts/commit/0d532cc120658f7cffec0b46fdb8fadbef4ec0fd))

## [0.10.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.9.0...ort-server-v0.10.0) (2026-04-01)


### Features

* Add support for S3 storage key prefixes ([b27ca4e](https://github.com/eclipse-apoapsis/helm-charts/commit/b27ca4e2818e82f445f4185b0f66170392d27ea0))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.59.0 ([be873c6](https://github.com/eclipse-apoapsis/helm-charts/commit/be873c6f0793b483059efc5c9d78c64c42723ee4))

## [0.9.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.8.1...ort-server-v0.9.0) (2026-03-25)


### Features

* Add support for all file storages ([2dbcec9](https://github.com/eclipse-apoapsis/helm-charts/commit/2dbcec909cd5cdffe4abd866ff5ce27f8d9feb6a))
* Add support for all secret storages ([bd53b05](https://github.com/eclipse-apoapsis/helm-charts/commit/bd53b05d9fe2ae5186934c3b3efa84086dba0947))

## [0.8.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.8.0...ort-server-v0.8.1) (2026-03-24)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.58.0 ([1fa3f8c](https://github.com/eclipse-apoapsis/helm-charts/commit/1fa3f8cac002501e4519a7c67b37b3626229a08e))

## [0.8.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.7.0...ort-server-v0.8.0) (2026-03-23)


### Features

* Add support for custom init containers ([b88b4dc](https://github.com/eclipse-apoapsis/helm-charts/commit/b88b4dc00b3756dc9c60370a5d7ef4d9c73dd80a))
* Support extra environment variables for the task cronjobs ([bbc9b9e](https://github.com/eclipse-apoapsis/helm-charts/commit/bbc9b9e4ed703fa0527a9f382f000002db7bfba7))

## [0.7.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.6.0...ort-server-v0.7.0) (2026-03-20)


### Features

* Add options to import certificates ([b519144](https://github.com/eclipse-apoapsis/helm-charts/commit/b5191448c2ec1d50ec9ead8a44f3e32aa529b510))
* Make the resource requests and limits configurable ([5a31e45](https://github.com/eclipse-apoapsis/helm-charts/commit/5a31e450cc78e32696f2a36b9d8421eb79b3f476))

## [0.6.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.5.2...ort-server-v0.6.0) (2026-03-19)


### Features

* Support extra volumes and volume mounts for the UI ([846c56f](https://github.com/eclipse-apoapsis/helm-charts/commit/846c56f30d499f0a2b64e25c91402ca11457b9b7))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.57.1 ([e8b31d5](https://github.com/eclipse-apoapsis/helm-charts/commit/e8b31d5fd4a504db0668ddc7c61b8a16636e903d))

## [0.5.2](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.5.1...ort-server-v0.5.2) (2026-03-13)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.56.0 ([b8b1662](https://github.com/eclipse-apoapsis/helm-charts/commit/b8b16626d837ec831efe7fb678c9327c2d65064c))
* update dependency eclipse-apoapsis/ort-server to v0.57.0 ([ea432f4](https://github.com/eclipse-apoapsis/helm-charts/commit/ea432f461f4eb240c3d5e45d3f705b7ef69a7395))

## [0.5.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.5.0...ort-server-v0.5.1) (2026-03-05)


### Bug Fixes

* Fix the check if the core liveness probe is enabled ([08d0df5](https://github.com/eclipse-apoapsis/helm-charts/commit/08d0df57fe339252489dd8ddcf2d2d146c8e1999))

## [0.5.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.4.0...ort-server-v0.5.0) (2026-03-05)


### Features

* Make the liveness probe for core configurable ([75e40dc](https://github.com/eclipse-apoapsis/helm-charts/commit/75e40dcfba9e143b944103faf8c1396435e5afc7))

## [0.4.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.3.0...ort-server-v0.4.0) (2026-03-05)


### Features

* add option to pass extra environment variables ([8c44d22](https://github.com/eclipse-apoapsis/helm-charts/commit/8c44d22b0e93a4a7de0e20afb80226ee3575336c))
* Configure the config secret provider ([72985c0](https://github.com/eclipse-apoapsis/helm-charts/commit/72985c0bb49ebb33032734c6ad703d213e37d52d))
* Make `allowSecretsFromConfig` configurable ([5c2c029](https://github.com/eclipse-apoapsis/helm-charts/commit/5c2c0294823ea1f90bad0db83a8c96ed282385dc))
* Support extra volumes and volume mounts for orchestrator and tasks ([850ad58](https://github.com/eclipse-apoapsis/helm-charts/commit/850ad584897d9d8c2be8bf060fdf91a9d44887b5))

## [0.3.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.2.1...ort-server-v0.3.0) (2026-03-03)


### Features

* Make the image pull secret configurable ([f547281](https://github.com/eclipse-apoapsis/helm-charts/commit/f547281057838dc3175704361fcbb19ba83880c8))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.55.0 ([53cb1b9](https://github.com/eclipse-apoapsis/helm-charts/commit/53cb1b96b37818e09ccb3a678ad813d42cd8169c))

## [0.2.1](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.2.0...ort-server-v0.2.1) (2026-02-27)


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.54.0 ([0ef8f41](https://github.com/eclipse-apoapsis/helm-charts/commit/0ef8f4154b3efc8562b8930760b4cac0410f8866))

## [0.2.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.1.0...ort-server-v0.2.0) (2026-02-19)


### Features

* Add service accounts for all pods ([4f895d1](https://github.com/eclipse-apoapsis/helm-charts/commit/4f895d18d7c816fcad3443212e912c8beb9eed81))
* Improve resource names and labels ([1cc0597](https://github.com/eclipse-apoapsis/helm-charts/commit/1cc05974f59ee1eee16809db21d6ed8267a57b86))


### Dependencies

* update dependency eclipse-apoapsis/ort-server to v0.53.0 ([767b8d3](https://github.com/eclipse-apoapsis/helm-charts/commit/767b8d3d840d6d9e214ff1ff0e2e5f8a09163e8d))

## [0.1.0](https://github.com/eclipse-apoapsis/helm-charts/compare/ort-server-v0.0.1...ort-server-v0.1.0) (2026-02-12)


### Features

* Add an initial Helm chart for the ORT Server ([247eda7](https://github.com/eclipse-apoapsis/helm-charts/commit/247eda71549595450890cef295cf9ff304f08f51))
* **ort-server:** Add missing JWT options ([f014c30](https://github.com/eclipse-apoapsis/helm-charts/commit/f014c3000be8f8ded04980b22b1fae803e0081af))
* **ort-server:** Complete worker configuration ([b438aa4](https://github.com/eclipse-apoapsis/helm-charts/commit/b438aa40ea94538eecedb70431ef2536cf3a8e2a))


### Dependencies

* **ort-server:** Upgrade ORT Server to 0.36.1 ([2a1e822](https://github.com/eclipse-apoapsis/helm-charts/commit/2a1e822b9a1e5aec47e98d406b9c294c783b5f2b))
* update dependency eclipse-apoapsis/ort-server to v0.43.0 ([577f204](https://github.com/eclipse-apoapsis/helm-charts/commit/577f2047e1ccb204f5f0b124f92603f6322a786f))
* update dependency eclipse-apoapsis/ort-server to v0.44.0 ([9a71d36](https://github.com/eclipse-apoapsis/helm-charts/commit/9a71d36770c0a9e2d4115aff91e6bf9926b1da62))
* update dependency eclipse-apoapsis/ort-server to v0.45.0 ([0f44cae](https://github.com/eclipse-apoapsis/helm-charts/commit/0f44caebb8a5339b3ae1c701692213fd54f06f11))
* update dependency eclipse-apoapsis/ort-server to v0.46.0 ([4c3ae51](https://github.com/eclipse-apoapsis/helm-charts/commit/4c3ae5164821db6d0a59195c728a2a31cc697dd1))
* update dependency eclipse-apoapsis/ort-server to v0.47.0 ([fb07830](https://github.com/eclipse-apoapsis/helm-charts/commit/fb078305fc03d3f23c73e4f04ed9abe238eb8dd0))
* update dependency eclipse-apoapsis/ort-server to v0.48.0 ([047fce6](https://github.com/eclipse-apoapsis/helm-charts/commit/047fce60ccd91f82daa4ce262ec9379de079379d))
* update dependency eclipse-apoapsis/ort-server to v0.49.0 ([5ff9f08](https://github.com/eclipse-apoapsis/helm-charts/commit/5ff9f081dfeb8b0e499b9a8d7d421639f002654f))
* update dependency eclipse-apoapsis/ort-server to v0.50.0 ([584f624](https://github.com/eclipse-apoapsis/helm-charts/commit/584f6240cd832524a9c95ee0bf4228ade58bdfe9))
* update dependency eclipse-apoapsis/ort-server to v0.51.0 ([f0d1bc4](https://github.com/eclipse-apoapsis/helm-charts/commit/f0d1bc4a24d892f6cc987ef019060400a1cafad5))
* update dependency eclipse-apoapsis/ort-server to v0.52.0 ([1cea13f](https://github.com/eclipse-apoapsis/helm-charts/commit/1cea13f66fecdb2b23a422539610d60b6f473243))
