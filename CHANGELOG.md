# Changelog for Ecto.Adapters.DynamoDB v3.x.x

[v2.x.x -> v3.x.x upgrade guide](/upgrade_guides/version_3_upgrade_guide.md)

## v3.7.0
- BREAKING: Adds support for :ecto_sql 3.15, which raises on column options it does not know about
  in migrations. The adapter-specific options to `add` and `modify` therefore have replacements
  that work on every supported version of :ecto_sql. Migrations using the old forms keep working
  on :ecto_sql < 3.15 but must be edited before they can run on 3.15+:
  - `add ..., range_key: true`: declare the range key with `primary_key: true` instead. The first
    primary key declared in a table is the HASH key and the second is the RANGE key. Declaring
    more than two now raises.
  - `modify :index_name, :type, provisioned_throughput: [r, w]`: list the index in the
    `global_indexes` option of `alter table` with its `index_name` and `provisioned_throughput`
    and no `keys`.
  - `add ..., hash_key: true`: never had any effect; remove it.

## v3.6.2

- `hackney` is no longer a runtime dependency (it stays for dev/test only). The adapter does not call hackney itself; it only reaches it through ExAws' default HTTP client. Apps that use hackney must now list it in their own dependencies. Apps can also configure another ExAws HTTP client (for example `ExAws.Request.Req`) and drop hackney altogether. This also allows `ex_aws` 2.7+, which requires `hackney ~> 4.0` when hackney is present.
- Requires :ex_aws_dynamo 4.3, which no longer passes through maps that look like DynamoDB
  attribute values. Fixes two regressions when running against that version:
  - Fetching, `update_all` or `delete_all` over more than one page of results failed with a
    `ValidationException`.
  - Updating a field to `nil` stored the map `%{"NULL" => "true"}` rather than a null.
- Uses the SPDX identifier `Apache-2.0` for the package license.
- Fixes the upgrade guide links and a typo in the docs.

## v3.6.1
- Adds support for handling three-element HTTP error tuples.

## v3.6.0

- Adds support for :ecto_sql 3.13
- Adds table_exists?/2

## v3.5.0

- Add support for concurrent fetch. See README.

## v3.4.1

- Update minimum Elixir to 1.13, update supported version to 1.17
- Fix warnings on Elixir 1.17
- Fix previously compile-time only config for maximum retry count to be runtime configurable

## v3.4.0

- Support for Ecto 3.11 (note that this breaks support for earlier versions of Ecto).
- Increase minimum Elixir version to 1.11

## v3.3.7

- Add retries to `insert`, `update` and `delete` when a transaction conflict occurs. Default
  retry count is 10 but may be configured with `:max_transaction_conflict_retries`

## v3.3.6

- Make `Ecto.Adapters.DynamoDB.decode_item/4` public

## v3.3.5

- Move logging messages from `info` to `debug` level

## v3.3.4

- Add support for logging via `Logger`.
- Fix some deprecation warnings
- Update github workflow to work again

## v3.3.3

- Fix crash when logging binary values that aren't printable strings, by base64
  encode them.

## v3.3.2

- Revert "Allow `replace` and `replace_all` to work in more situations" as
  it prevented it working in other situations.

## v3.3.1

- Allow `replace` and `replace_all` to work in more situations
- Fix reserved word names in `delete_all`
- Fix removal of empty mapsets when `remove_nil_fields_on_update` is set

## v3.3.0

- Add support for table stream configuration

## v3.2.0

- Fix migrations support for ecto_sql 3.7.2
- Fix warnings on Elixir 1.13
- Raise minimum Elixir version to 1.10
- Add dialyzer run to CI workflow

## v3.1.3

- Support `:empty_mapset_to_nil` for `insert_all` function
- Fix error decoding parameterized field on schema load

## v3.1.2

- Support update operations for the `:empty_map_set_to_nil` option.

## v3.1.1

- Support for `ecto_sql` version 3.6.

## v3.1.0

- Add `:nil_to_empty_mapset` and `:empty_mapset_to_nil` configuration options.

## v3.0.3

- Constrain ecto_sql requirement to 3.5.x. 3.6 introduces interface changes that are not yet supported.

## v3.0.2

- Add handling for `nil` values in `DynamoDBSet.is_equal?`

## v3.0.1

- Maintain backwards compatibility for Ecto versions 3.0 <= 3.4 - all major version 3 releases of Ecto should now be supported

## v3.0.0

### Enhancements

#### Configuration

- Per-repo configuration support

#### Dependencies

- Upgrade to and support for [Ecto](https://github.com/elixir-ecto/ecto) version 3.5 or higher (lower versions not supported by this release)
- Upgrade [ExAws.Dynamo](https://github.com/ex-aws/ex_aws_dynamo) to version 4 - recommend reviewing upgrade guide in that repo
- Upgrade Hackney to v1.17.3
