setup:
	[ ! -f .envrc ] && (cp .envrc.EXAMPLE .envrc && echo "Please setup .envrc" ) || true
	direnv allow .

plan:
	terraform plan -out=tfplan -target=${TARGET}
	tf-summarize tfplan

plan_ingress:
	terraform plan -out=tfplan -target=module.shadowsock_aus.aws_vpc_security_group_ingress_rule.allow_in_ipv4_https -target=module.shadowsock_us2.aws_vpc_security_group_ingress_rule.allow_in_ipv4_https -target=module.shadowsock_us.aws_vpc_security_group_ingress_rule.allow_in_ipv4_https -target=module.shadowsock_tokyo.aws_vpc_security_group_ingress_rule.allow_in_ipv4_https

check-diff:
	terraform plan -out=tfplan.tmp -lock=false && tf-summarize tfplan.tmp && rm tfplan.tmp

apply:
	terraform apply tfplan && rm tfplan
	bash scripts/sync-ci-tls.sh

destroy:
	terraform plan -destroy -out=tfplan -target=${TARGET}
	tf-summarize tfplan

update_s3:
	TARGET=aws_s3_object.shadowsock_files $(MAKE) plan
	$(MAKE) apply
