defmodule SF.Contact do
  alias SF.{Account, Contact}

  defstruct [
    :id,
    :name,
    :email,
    :phone,
    :title,
    :biography,
    :biography_image_url,
    roles: ["Staff"]
  ]

  def internet2_staffs_json(client) do
    %{internet2_staffs: internet2_staffs(client)}
    |> Poison.encode!()
  end

  def internet2_staffs(client) do
    {:ok, %{done: true, records: records}} =
      ExForce.query(
        client,
        "select Id, Name, Email, Title, Phone, Biography__c, Biography_image_URL__c from Contact where status__c = \'Active\' and Contact.Id
      in (select Contact__c from Contact_Affiliation__c where Status__c = \'Current\' and Role__c =
      \'Staff\' and Program__c = \'Internet2 Administration\' and Service__c =
      \'Human Resources\' and Account__c = \'#{internet2_account_id(client)}\') ORDER BY LastName, FirstName"
      )

    execs = internet2_exec_affiliations(client)

    records
    |> Enum.map(fn record -> Map.fetch!(record, :data) end)
    |> Enum.map(&parse_contact/1)
    |> Enum.map(fn contact -> set_executive(execs, contact) end)
  end

  def internet2_exec_affiliations(client) do
    {:ok, %{done: true, records: records}} =
      ExForce.query(
        client,
        "select Contact__c from Contact_Affiliation__c where Role__c = \'Executive\' and Account__c = \'#{
          internet2_account_id(client)
        }\'"
      )

    records |> Enum.map(&Map.fetch!(&1.data, "Contact__c"))
  end

  defp parse_contact(record) do
    %Contact{
      id: record["Id"],
      name: record["Name"],
      email: record["Email"],
      phone: record["Phone"],
      title: record["Title"],
      biography: record["Biography__c"],
      biography_image_url: record["Biography_image_URL__c"]
    }
  end

  defp set_executive(exec_ids, contact) do
    if Enum.member?(exec_ids, contact.id) do
      %{contact | roles: ["Executive" | contact.roles]}
    else
      contact
    end
  end

  defp internet2_account_id(client) do
    client |> Account.find_by("Name", "Internet2") |> Map.fetch!(:id)
  end
end
