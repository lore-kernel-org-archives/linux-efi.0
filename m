Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030356;
	b=lpXrr2ZuEjG1xFfhN406fMiN66Zv4x6CQwJdt9Km9Wr5iwTNeC00jAOUAQtANXSZEp3d
	 Ens8q/Ll0rtG/tY8A5hf6FDTlnJoogERsU36HBTjKPqcIu+2qLw4EsxO6iQWCccqCMkxF
	 krOCrQS9Ymu6ZU94GLy2kOius43HAQpLn9ADI4g3XoLNfaBdChQVDW7BnHUneu6CefjeD
	 TBOlzmSvyH1Qs/7oxMxGRqNHjtoFDioBP9hcLRpbNjj2ZOPP0hugl1HrYghdKoKpDK8vT
	 iv9rlRwnqbBrLakJdvqYf5x9E+BJFKERyUQcwPH5HU+SOrM7uV+smMsaDTNPWvx6sKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030356;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=20hmEOcB8Hhi7pI/KqhfbeNZhE94ty/qyT389VjRJ+0=;
	b=lth3gCkGvQlHHOqAZViVOJ+trrD05Z4whpkuMiJ9QqPIrrQR82KcyRelu8HOCStis94I
	 OaXhRFWsuHAlkpb1iQLOc851Ch8BqL0XFeQ94yTzRMtyM8bL0NLpjAV3D2VlykXD6sJth
	 cHtnNMAq474XdOe7HvO366KwktHJjM7VExVEVfI8C+2Pix6h4lYVNr/rXx6VpXXo6E0tm
	 b3V6cI0ZGYZDO/dNXfkkjcypGDOO4gfI3JgEWpVDKUB1mQHLcOGwIahzaLMY6jIuK+HOa
	 KKisewIjKo3wt+Co4BQhZvcavR0Nqt13vrW5PbABmnNDt4iO3gznzNVTLZv5ViMmcXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L92Nv0on;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B258C606A333;
	Wed, 23 Dec 2026 12:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L92Nv0on
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D68E1F000D9;
	Wed, 23 Dec 2026 12:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030356;
	bh=20hmEOcB8Hhi7pI/KqhfbeNZhE94ty/qyT389VjRJ+0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L92Nv0on4N8MVIyfqqmwEd7wkurA8MLWbPRSPz5LE+nQKwZ+zyCG31kfUMlgT4UxO
	 2KRS9HY0SDcX/RQZhcnbflYXyWjjtrcgiFLaWS3fPFk2gRQO8OauPUOZ8r/I4yi2HW
	 ciREz7bD1YZaG4FjfeeOKpPTnSnIU8PhBLuwAAl43F9Y3YdjJrQVQwzUWl/GLvescR
	 MeuYbirivktnX+bV67IQ80l1Gs6t5SP/HR/A8Xd3So5hbQn0MhD1+SogphiI1mLMv4
	 28MgXcQr0WEeHeed8dmsoF3h0icOvEE7zG1aRli+4Z85ENb4AOAUCpvPLuIt7jZYpD
	 CwdGXEGuBeFQA==
Message-ID: <sashiko-outbox-286153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] firmware: dmi: Add support for reading the SMBIOS3
 entry point from DT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frieder Schrempf" <frieder@fris.de>, "Jean Delvare" <jdelvare@suse.com>
Cc: "Adriana Nicolae" <adriana@arista.com>, "Ard Biesheuvel" <ardb@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "Rob Herring" <robh@kernel.org>, linux-efi@vger.kernel.org, devicetree@vger.kernel.org, "Frieder
 Schrempf" <frieder.schrempf@kontron.com>, conor+dt@kernel.org
In-Reply-To: <20261223-dmi-smbios-from-dt-v6-1-3c2a2cbee1de@kontron.com>
References: <20261223-dmi-smbios-from-dt-v6-1-3c2a2cbee1de@kontron.com>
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
Date: Wed, 23 Dec 2026 12:52:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] firmware: dmi: CONFIG_DMI and dmi_setup() require EFI on
  ARM/ARM64/RISC-V
- [Medium] firmware: dmi: dmi_scan_from_dt() runs before DT unflattening
  on x86
- [Medium] firmware: dmi: 64-bit DT address truncated to 32-bit in
  dmi_scan_from_dt()
--

commit ab38ca3dd8dc4df97b1399d44184479cba7ef2c8
Author: Adriana Nicolae <adriana@arista.com>

firmware: dmi: Add support for reading the SMBIOS3 entry point from DT

This commit adds dmi_scan_from_dt() to look up the physical address of
an SMBIOS3 entry point from the /chosen/smbios3-entrypoint device tree
property when not booted via EFI.

> diff --git a/drivers/firmware/dmi_scan.c b/drivers/firmware/dmi_scan.c
> index a3f7dabd49554..7341f56a1b55e 100644
> --- a/drivers/firmware/dmi_scan.c
> +++ b/drivers/firmware/dmi_scan.c

[ ... ]

> @@ -674,6 +677,45 @@ static int __init dmi_smbios3_present(const u8 *buf)

[ ... ]

> +static bool __init dmi_scan_from_dt(void)
> +{
> +	char buf[SMBIOS3_ENTRY_POINT_SIZE];
> +	const void *prop;
> +	void __iomem *p;
> +	u64 addr;
> +	int len;
> +
> +	if (!IS_ENABLED(CONFIG_OF) || !of_chosen)
> +		return false;

[Severity: Medium]
Can dmi_scan_from_dt() ever find of_chosen on x86?

In arch/x86/kernel/setup.c:setup_arch(), x86_init.resources.dmi_setup()
runs before x86_flattree_get_config() calls
unflatten_and_copy_device_tree().  Because of_chosen is only populated
during DT unflattening, it is always NULL here on x86, silently skipping
the DT property on non-EFI DT-booted x86 systems.

> +
> +	prop =3D of_get_property(of_chosen, "smbios3-entrypoint", &len);
> +	if (!prop || (len !=3D sizeof(u32) && len !=3D sizeof(u64)))
> +		return false;
> +
> +	if (len =3D=3D sizeof(u64))
> +		addr =3D get_unaligned_be64(prop);
> +	else
> +		addr =3D get_unaligned_be32(prop);
> +
> +	p =3D dmi_early_remap(addr, SMBIOS3_ENTRY_POINT_SIZE);

[Severity: Medium]
Can passing u64 addr directly to dmi_early_remap() silently truncate
64-bit DT addresses on 32-bit kernels?

When CONFIG_PHYS_ADDR_T_64BIT=3Dn (such as 32-bit ARM without LPAE or
RV32), dmi_early_remap() takes a 32-bit resource_size_t.  A two-cell
address at or above 4 GiB drops its upper bits, so memcpy_fromio() reads
an unrelated low physical address and can trigger a boot-time bus fault.

Checking that addr and addr + SMBIOS3_ENTRY_POINT_SIZE fit within
PHYS_ADDR_MAX before remapping would avoid this.

[ ... ]

> @@ -722,6 +764,13 @@ static void __init dmi_scan_machine(void)
>  			dmi_available =3D 1;
>  			return;
>  		}
> +	} else if (dmi_scan_from_dt()) {
> +		/*
> +		 * Not booted via EFI: the bootloader may have passed the
> +		 * SMBIOS3 entry point in the device tree.
> +		 */
> +		dmi_available =3D 1;
> +		return;
>  	} else if (IS_ENABLED(CONFIG_DMI_SCAN_MACHINE_NON_EFI_FALLBACK)) {

[Severity: Medium]
Is dmi_scan_from_dt() reachable on ARM, ARM64, or RISC-V kernels built
with CONFIG_EFI=3Dn?

arch/arm/Kconfig, arch/arm64/Kconfig, and arch/riscv/Kconfig still make
config DMI depend on EFI.  Even if enabled, the only dmi_setup() callers
on those architectures (arm_dmi_init() in arm-runtime.c and
riscv_dmi_init() in riscv-runtime.c) are only built under CONFIG_EFI.

As a result, non-EFI DT-only kernel builds on these architectures cannot
discover SMBIOS3 tables through this path unless the Kconfig dependency
is relaxed (for example to EFI || OF) and the dmi_setup() initcall is
moved out of CONFIG_EFI-gated files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-dmi-smbios=
-from-dt-v6-1-3c2a2cbee1de@kontron.com?part=3D1
