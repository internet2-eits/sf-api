defmodule SF.Account do
  defstruct [
    :id,
    :name,
    :member_type,
    :member_category,
    :mou_participant,
    :member_join_date,
    :status,
    :website,
    :incommon_participant,
    :incommon_participation,
    :imis_id,
    :membership_status
  ]

  def find_by(client, key, value) do
    {:ok, %{records: records}} =
      ExForce.query(client, "select Id, Name from Account where #{key} = \'#{value}\'")

    records |> hd |> Map.fetch!(:data) |> convert_to_struct()
  end

  defp convert_to_struct(account) do
    %SF.Account{
      id: account["Id"],
      name: account["Name"],
      member_type: account["Member_Type__c"],
      member_category: account["Member_Category__c"],
      mou_participant: account["MOU_Participant__c"],
      member_join_date: account["Member_Join_Date__c"],
      status: account["Status__c"],
      website: account["Website"],
      incommon_participant: account["InCommon_Participant__c"],
      incommon_participation: account["InCommon_Participation__c"],
      imis_id: account["iMIS_ID__c"],
      membership_status: account["Membership_Status__c"]
    }
  end
end
