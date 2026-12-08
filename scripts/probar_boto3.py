import boto3
sts = boto3.client('sts')
resp = sts.get_caller_identity()
print(resp)
