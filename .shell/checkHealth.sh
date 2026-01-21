sudo apt-get install jq
export API_URL_SSM="`aws ssm get-parameter --name /t-f6fc607f-790bb914/$1/api/url`"
export API_URL=`echo $API_URL_SSM | jq -r '.Parameter.Value'`
curl --fail "$API_URL$2"