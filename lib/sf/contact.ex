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
    executive: false
  ]

  def internet2_staffs_json(client) do
    %{internet2_staffs: internet2_staffs(client)}
    |> Poison.encode!()
  end

  def internet2_staffs(client) do
    %{done: true, records: records, totalSize: __} =
      Forcex.query(
        "select Id, Name, Email, Title, Phone, Biography__c, Biography_image_URL__c from Contact where status__c = \'Active\' and Contact.Id
      in (select Contact__c from Contact_Affiliation__c where Status__c = \'Current\' and Role__c =
      \'Staff\' and Program__c = \'Internet2 Administration\' and Service__c =
      \'Human Resources\' and Account__c = \'#{internet2_account_id(client)}\') ORDER BY LastName, FirstName",
        client
      )

    exec_ids =
      internet2_exec_affiliations(client)
      |> Enum.map(fn %{Contact__c: id} -> id end)

    records
    |> Enum.map(&parse_contact(&1))
    |> Enum.map(fn contact -> set_executive(exec_ids, contact) end)
  end

  def internet2_exec_affiliations(client) do
    %{done: true, records: records, totalSize: _} =
      Forcex.query(
        "select Contact__c from Contact_Affiliation__c where Role__c = \'Executive\'",
        client
      )

    records
  end

  defp parse_contact(record) do
    %{
      Id: id,
      Name: name,
      Email: email,
      Phone: phone,
      Title: title,
      Biography__c: biography,
      Biography_image_URL__c: biography_image_url
    } = record

    %Contact{
      id: id,
      name: name,
      email: email,
      phone: phone,
      title: title,
      biography: biography,
      biography_image_url: biography_image_url
    }
  end

  defp set_executive(exec_ids, contact) do
    if Enum.member?(exec_ids, contact.id) do
      %{contact | executive: true}
    else
      contact
    end
  end

  defp internet2_account_id(client) do
    %{done: true, records: [%{Id: id, Name: "Internet2"}], totalSize: 1} =
      client |> Account.find_by("Name", "Internet2")

    id
  end
end
