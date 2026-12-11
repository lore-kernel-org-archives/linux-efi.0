Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018356;
	b=DLP36Org0E6fQ0a31bVG8Z0uiJ1Nd6x9LsZRwaZ6nbZWNN+vtcH6Rs8hoAUuB9SdFri6
	 fwz/wXO7v/sYIVLNL26VzfzN9m8GWSFyzbNJ5ybZ1S8a6E+gGjBBDypXKjvSdfUr9v1z3
	 cAwPQKWKpEpebeCJkleo4gvoK9xUVX5mZHKG58K46MWspKj17tvm0fyctvTmNh22XTEEW
	 HIacYIgVhhd3KOXOKmF5Uolti4ya5fbaDa/qrwkcZnUcetcZNJuqyQR3O8tO+glw1IyJV
	 h6aXPVb4m5aCKdEzEVP3Klw4zmfMkyCi/8XKgtncEM1/C1yMinPfOfj3vPZCWCq4Qlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018356;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ajSZXHEiX1YFKVLPDaL4T2Ja0jgjAu/hQQ8alOrf1PQ=;
	b=HlWoHcpvzaHef9E/7w+PpUBAK/zaDFDS91Lae3tQULU7YpqfKXneZiDLRK7h2LWJ4y4h
	 R6rR/EoWCl6IrcDmyiE0LUnQfagCnqJbQcopAvE6UpJONxArvZHe1QM5h4KUb7ac4e45X
	 AJCGBW8jB+Ktdn+CjJDeYCok1ptIDVZ28KVfZmTFok/DCEgJbKaVt3YEswrWFh+am8zqw
	 pN+sKyRFA4RREy7lCHc4gdyphpMcLMFCKLIglVMjPTZeKIWZRvCWkiWmb85sBExGD7OJT
	 55qfDB36R3spqjjE65vV1ke9711T1/mp9MEpH7ARC50JHnRmuT5F5hGHmIpsr26LYjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiOXx8Yx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC90606A31D
	for <linux-efi@vger.kernel.org>; Fri, 11 Dec 2026 19:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiOXx8Yx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFAD11F01563;
	Fri, 11 Dec 2026 19:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018356;
	bh=ajSZXHEiX1YFKVLPDaL4T2Ja0jgjAu/hQQ8alOrf1PQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JiOXx8Yxj2P+9BZjc4rHyUo843BZfA0fhJZLnV0f3QP9hezzSqHTxBsKgyrC61Q44
	 KewxKmIovQ4zqmwKbmdMHgXe0PStTe69NS6pE6pCcMUZ+JQDs4wRUo5xqe0hvA265a
	 souhhHAPf7hyVlkI/RzeK94v8Wy7olOuCF1cIqzFeT+osOvf1RVzXJ8ENHIqXcp18Z
	 S5niPsSCxDZ/1IMkUTe43fy56T0iCLq7wpzdivxe8rmBlH61Qk0Mata2otVcD6bnhw
	 hXshjYLKHzlaB7VENbyyIet2mhJp2sZX7P0/mUFCnL3LZztFy5Ykq7bfCYDYlS55YJ
	 kNdZ1+ZXkY3PQ==
Message-ID: <sashiko-outbox-264453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] efi: Make the runtime service timeout configurable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>, "Ard Biesheuvel" <ardb@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "Breno Leitao" <leitao@debian.org>, "Yeoreum
 Yun" <yeoreum.yun@arm.com>
Cc: linux-efi@vger.kernel.org, "Atish Patra" <atishp@meta.com>
In-Reply-To: <20261211-efi-runtime-timeout-v1-1-cb046d149603@meta.com>
References: <20261211-efi-runtime-timeout-v1-1-cb046d149603@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:45:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] efi: runtime_timeout sysfs file exposed when runtime wrappers
  are unused
--

commit 9c5366e2195a235150fb92ca1f8405ccb9901d12
Author: Atish Patra <atishp@meta.com>

efi: Make the runtime service timeout configurable

This commit replaces the fixed 120-second EFI runtime service timeout
with a runtime-configurable efi_rts_timeout variable exposed via
/sys/firmware/efi/runtime_timeout.

Link: https://lore.kernel.org/20260903113238.2291844-1-yeoreum.yun@arm.com/

> diff --git a/drivers/firmware/efi/efi.c b/drivers/firmware/efi/efi.c
> index daf578d9a328c..633361eab7140 100644
> --- a/drivers/firmware/efi/efi.c
> +++ b/drivers/firmware/efi/efi.c

[ ... ]

> @@ -156,15 +166,48 @@ static ssize_t fw_platform_size_show(struct kobject=
 *kobj,
>  	return sysfs_emit(buf, "%d\n", efi_enabled(EFI_64BIT) ? 64 : 32);
>  }

[ ... ]

>  static const struct kobj_attribute efi_attr_fw_platform_size =3D
>  	__KOBJ_ATTR_RO(fw_platform_size);
> +static const struct kobj_attribute efi_attr_runtime_timeout =3D
> +	__KOBJ_ATTR_RW_MODE(runtime_timeout, 0644);
> =20
>  static const struct attribute *const efi_subsys_attrs[] =3D {
>  	&efi_attr_systab.attr,
>  	&efi_attr_fw_platform_size.attr,
> +	&efi_attr_runtime_timeout.attr,
>  	&efi_attr_fw_vendor.attr,
>  	&efi_attr_runtime.attr,
>  	&efi_attr_config_table.attr,

[Severity: Low]
Should /sys/firmware/efi/runtime_timeout be hidden when runtime-wrappers.c
is not in use?

Adding efi_attr_runtime_timeout unconditionally to efi_subsys_attrs[]
exposes the file on all EFI_BOOT systems, including when runtime services
are disabled (for example with efi=3Dnoruntime) or bypass runtime-wrappers.c
(x86 mixed mode and Xen paravirt).

On those systems reads still report 120 and writes succeed silently even
though efi_rts_timeout is never enforced.

Because arch/x86/platform/efi/efi.c overrides the weak
efi_attr_is_visible() without chaining to the generic version, creating
the file conditionally in efisubsys_init() when native runtime wrappers
and efi_rts_wq are active would cover both x86 and non-x86.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-efi-runtim=
e-timeout-v1-1-cb046d149603@meta.com?part=3D1
