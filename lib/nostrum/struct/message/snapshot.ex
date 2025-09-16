defmodule Nostrum.Struct.Message.Snapshot do
  @moduledoc """
  Represents a minimal snapshot of a Discord message, as used in message forwarding.

  Only includes a subset of fields:
  - type
  - content
  - embeds
  - attachments
  - timestamp
  - edited_timestamp
  - flags
  - mentions
  - mention_roles
  - stickers
  - sticker_items
  - components
  """

  alias Nostrum.Util

  alias Nostrum.Struct.{Embed, User, Sticker, Component, Attachment}
  alias Nostrum.Struct.Guild.Role

  defstruct [
    :type,
    :content,
    :embeds,
    :attachments,
    :timestamp,
    :edited_timestamp,
    :flags,
    :mentions,
    :mention_roles,
    :stickers,
    :sticker_items,
    :components
  ]

  @typedoc """
  [Discord API Message Object Type Documentation](https://discord.com/developers/docs/resources/channel#message-object-message-types)

  - `0`  - `DEFAULT`
  - `1`  - `RECIPIENT_ADD`
  - `2`  - `RECIPIENT_REMOVE`
  - `3`  - `CALL`
  - `4`  - `CHANNEL_NAME_CHANGE`
  - `5`  - `CHANNEL_ICON_CHANGE`
  - `6`  - `CHANNEL_PINNED_MESSAGE`
  - `7`  - `GUILD_MEMBER_JOIN`
  - `8`  - `GUILD_BOOST`
  - `9`  - `GUILD_BOOST_TIER_1`
  - `10` - `GUILD_BOOST_TIER_2`
  - `11` - `GUILD_BOOST_TIER_3`
  - `12` - `CHANNEL_FOLLOW_ADD`
  - `14` - `GUILD_DISCOVERY_DISQUALIFIED`
  - `15` - `GUILD_DISCOVERY_REQUALIFIED`
  - `16` - `GUILD_DISCOVERY_GRACE_PERIOD_INITIAL_WARNING`
  - `17` - `GUILD_DISCOVERY_GRACE_PERIOD_FINAL_WARNING`
  - `18` - `THREAD_CREATED`
  - `19` - `REPLY`
  - `20` - `CHAT_INPUT_COMMAND`
  - `21` - `THREAD_STARTER_MESSAGE`
  - `22` - `GUILD_INVITE_REMINDER`
  - `23` - `CONTEXT_MENU_COMMAND`
  - `24` - `AUTO_MODERATION_ACTION`
  - `25` - `ROLE_SUBSCRIPTION_PURCHASE`
  - `26` - `INTERACTION_PREMIUM_UPSELL`
  - `27` - `STAGE_START`
  - `28` - `STAGE_END`
  - `29` - `STAGE_SPEAKER`
  - `31` - `STAGE_TOPIC`
  - `32` - `GUILD_APPLICATION_PREMIUM_SUBSCRIPTION`
  - `36` - `GUILD_INCIDENT_ALERT_MODE_ENABLED`
  - `37` - `GUILD_INCIDENT_ALERT_MODE_DISABLED`
  - `38` - `GUILD_INCIDENT_REPORT_RAID`
  - `39` - `GUILD_INCIDENT_REPORT_FALSE_ALARM`
  - `44` - `PURCHASE_NOTIFICATION`
  - `46` - `POLL_RESULT`
  """
  @type type :: integer()

  @typedoc "The content of the message"
  @type content :: String.t()

  @typedoc "List of embedded content in the message"
  @type embeds :: [Embed.t()]

  @typedoc "List of attached files in the message"
  @type attachments :: [Attachment.t()]

  @typedoc "When the message was sent"
  @type timestamp :: DateTime.t()

  @typedoc "When the message was edited"
  @type edited_timestamp :: DateTime.t() | nil

  @typedoc "Message flags (bitwise)"
  @type flags :: integer() | nil

  @typedoc "List of users mentioned in the message"
  @type mentions :: [User.t()] | nil

  @typedoc "List of role ids mentioned in the message"
  @type mention_roles :: [Role.id()] | nil

  @typedoc "List of stickers in the message"
  @type stickers :: [Sticker.t()] | nil

  @typedoc "Array of Message Sticker Item Objects"
  @type sticker_items :: [Sticker.t()] | nil

  @typedoc "List of Message Components"
  @type components :: [Component.t()] | nil

  @type t :: %__MODULE__{
          type: type,
          content: content,
          embeds: embeds,
          attachments: attachments,
          timestamp: timestamp,
          edited_timestamp: edited_timestamp,
          flags: flags,
          mentions: mentions,
          mention_roles: mention_roles,
          stickers: stickers,
          sticker_items: sticker_items,
          components: components
        }

  @doc false
  def to_struct(%{message: msg}), do: to_struct(msg)

  def to_struct(map) do
    new =
      map
      |> Map.new(fn {k, v} -> {Util.maybe_to_atom(k), v} end)
      |> Map.update(:type, nil, & &1)
      |> Map.update(:content, nil, & &1)
      |> Map.update(:embeds, nil, &Util.cast(&1, {:list, {:struct, Embed}}))
      |> Map.update(:attachments, nil, &Util.cast(&1, {:list, {:struct, Attachment}}))
      |> Map.update(:timestamp, nil, &Util.maybe_to_datetime/1)
      |> Map.update(:edited_timestamp, nil, &Util.maybe_to_datetime/1)
      |> Map.update(:flags, nil, & &1)
      |> Map.update(:mentions, nil, &Util.cast(&1, {:list, {:struct, User}}))
      |> Map.update(:mention_roles, nil, &Util.cast(&1, {:list, Role.id()}))
      |> Map.update(:stickers, nil, &Util.cast(&1, {:list, {:struct, Sticker}}))
      |> Map.update(:sticker_items, nil, &Util.cast(&1, {:list, {:struct, Sticker}}))
      |> Map.update(:components, nil, &Util.cast(&1, {:list, {:struct, Component}}))

    struct(__MODULE__, new)
  end
end
