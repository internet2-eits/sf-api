defmodule SF.Account do
  defstruct [
    :Id,
    :Name,
    :Member_Type__c,
    :Member_Category__c,
    :MOU_Participant__c,
    :Member_Join_Date__c,
    :Status__c,
    :Website,
    :InCommon_Participant__c,
    :InCommon_Participation__c,
    :iMIS_ID__c,
    :Membership_Status__c
  ]

  # client = Forcex.Client.login |> Forcex.Client.locate_services
  def find_by(client, key, value) do
    Forcex.query("select Id, Name from Account where #{key} = \'#{value}\'", client)
  end
end
