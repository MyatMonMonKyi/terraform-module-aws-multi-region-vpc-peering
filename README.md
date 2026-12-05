## Golden AMI
### Customized images downloading fake services binary file. ubuntu, t3-micro, hvm are used. 
- Create customized images for customer-profile, account, and statement in three different regions.
- Default region is ap-southeast-1 
```
$ cat ~/.aws/config 
[default]
login_session = arn:aws:iam::735551729366:user/aws-master
region = ap-southeast-1
```

- Testing credentials with other region
``` 
aws sts get-caller-identity --region --ap-southeast-2
```
```
$ aws sts get-caller-identity --region ap-southeast-2
{
    "UserId": "AIDA2WQSMV3LF3F6RHZ5P",
    "Account": "735551729366",
    "Arn": "arn:aws:iam::735551729366:user/aws-master"
}
```
- Build images by each region
```
packer build -var-file="variables.pkrvars.hcl" -only="amazon-ebs.ubuntu-tokyo" .
packer build -var-file="variables.pkrvars.hcl" -only="amazon-ebs.ubuntu-sydney" .
packer build -var-file="variables.pkrvars.hcl" -only="amazon-ebs.ubuntu-singapore" .

```
- Records
```
==> Wait completed after 4 minutes 7 seconds

==> Builds finished. The artifacts of successful builds are:
--> amazon-ebs.ubuntu-tokyo: AMIs were created:
ap-northeast-1: ami-071388b1ea40ed1bb
```
```
Build 'amazon-ebs.ubuntu-sydney' finished after 4 minutes 36 seconds.

==> Wait completed after 4 minutes 36 seconds

==> Builds finished. The artifacts of successful builds are:
--> amazon-ebs.ubuntu-sydney: AMIs were created:
ap-southeast-2: ami-0d8d2a7b82f875076
```
```

==> Wait completed after 5 minutes 19 seconds

==> Builds finished. The artifacts of successful builds are:
--> amazon-ebs.ubuntu-singapore: AMIs were created:
ap-southeast-1: ami-082e604b0de8e7dc2
```


## EC2

```
# Check whether instances in mentioned regions have checked in yet:
aws ssm describe-instance-information --region xxxx


# Start sesssion of EC2 at the non-default region:
aws ssm start-session --target i-xxx --region xxx
```

## Core Command 

```
# 1.Change user without changing the interactive shell:
sudo -u ubuntu -i
```
## Clean Up
- Deregister AMI & Snapshot
```
# Query AMI 
aws ec2 describe-images --owners self --query 'Images[*].[ImageId,Name,BlockDeviceMappings[*].Ebs.SnapshotId]' --output table

# Deregister AMI & Snapshot
aws ec2 deregister-image --image-id ami-xxxxxxxx && \
aws ec2 delete-snapshot --snapshot-id snap-yyyyyyyy 
```

## Record
![Architecture diagram](assets/Record_1.png)

## References

https://registry.terraform.io/browse/modules
https://github.com/terraform-aws-modules/terraform-aws-vpc
