Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116224;
	b=ng7aGcB/YRtG6Oc2NsinKUjI7X4POIZobdjgFrJOpd4eG7Lq5mRNvw1MgvX5WgkkS0c1
	 gwlc6W01SvA2DG20NlXb6NL83JQSWV0YTGKrshS5/KVIewZgXDDiUVzbtrTI3gfQMBjTJ
	 tbdOwC+fMKRmiR7hE6HitJpfpzuUBfuR2XZDopu/KKfdIkV/eq5uG5Ave81lQhzcSOF5a
	 P5l0OlKjFtaucSbhhHzQS2dBI4riulg8a4YWnq+gn7hlOg6KuYK4XVSKyIiOWN+a1+u7J
	 wcoWdUsv3f4vHsZFlaB8N+pvYXquG9IqXmvOxw3U+h/2SrTTNN4RiJu20IsT/yTJfEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116224;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3O0GewGe4s4AdWZg74KJxfmvsdGcPy9MuCsZ9hvIPCA=;
	b=QJHYGB+BBmnszYN2+sOoivx411EOftzck+VMcRgTYsBnhCGMRI3G7FDEsiNCjGrkUmjG
	 25YLIYw/ikZayQkSzCajuZhvIJgJQ5vlCuKvx4FSbIAEhX03F8x+MsidvMrYVuehR1tOK
	 Ljlng0M4CX8g/Qv9Oa+uTcrNc39+7uICLtMd9IrSBpu2dIiz/OxuyA2PDbNERa6jCJf8Y
	 WVewNMybCdWaLLy+RG0wrE4aksYAqq9O6mRvQU1Xdl6OmM4ku3ComGy/giFSS0DRiY7mN
	 +twVsl7kKHS+EUmhlujU8kh5Pgk7C3CyjYhpcj6GR5JeteAWWhSCql6j0ZwkTtTcAcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RX1J51xp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578DC606A31A
	for <linux-efi@vger.kernel.org>; Thu, 24 Dec 2026 12:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RX1J51xp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 609421F000D9;
	Thu, 24 Dec 2026 12:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116223;
	bh=3O0GewGe4s4AdWZg74KJxfmvsdGcPy9MuCsZ9hvIPCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RX1J51xpeti30Fg3qj7Ize9jJ9cnG968AIjZvJOv1LKCTaNZtwhD5SwWUOOlaUUFY
	 /pmngUPNN/XAcVNhF+aieaksn3DaUvHjqivhKjSY6KR2HZzPR/BnNqtdMQ9OlQMnPC
	 d0VqAL9lZBW1L0WpFowIG4JlEe6bFWnuUNHQ0gGz6WvlhYwnJh2lOfjOTVy0suikuW
	 y/jPu3WOCUkbD70YIu8mmQaVNJxRmjMdualA7yAEhMiAleLYeG1/VYcMA6BwS4XEtk
	 lMcdp4AZ0BhLvJ+m8JkqTzJBTg/WvLaAGjD6vFpn8yp2C20nerparb2RvYQZDYrpkl
	 HhKouucmbzTOA==
Message-ID: <sashiko-outbox-287325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 08/10] efi/libstub: Install the
 LINUX_EFI_VTPM_GUID configuration table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: "David Howells" <dhowells@redhat.com>, "Eric Biggers" <ebiggers@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul Moore" <paul@paul-moore.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Stefan Berger" <stefanb@linux.ibm.com>, linux-efi@vger.kernel.org, x86@kernel.org
In-Reply-To: <20261224122500.2024904-9-jarkko@kernel.org>
References: <20261224122500.2024904-1-jarkko@kernel.org>
 <20261224122500.2024904-9-jarkko@kernel.org>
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
Date: Thu, 24 Dec 2026 12:43:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] efi/libstub: efi_vtpm_proxy_load() rejects non-Secure-Boot UEFI
  firmware
- [Low] efi/libstub: efi_parse_options() rejects duplicate
  vtpm_proxy_elf=3D overrides
--

commit 6998d9278d6919df0d5f41477c2db7bb500504c8
Author: Jarkko Sakkinen <jarkko@kernel.org>

efi/libstub: Install the LINUX_EFI_VTPM_GUID configuration table

This commit adds the vtpm_proxy_elf=3D kernel parameter to the EFI stub to
load a vTPM 2.0 emulator ELF from the kernel's EFI volume into a
LINUX_EFI_VTPM_GUID configuration table when Secure Boot is disabled.

> diff --git a/drivers/firmware/efi/libstub/efi-stub-helper.c b/drivers/fir=
mware/efi/libstub/efi-stub-helper.c
> index e50deec996865..31dc21d7ba103 100644
> --- a/drivers/firmware/efi/libstub/efi-stub-helper.c
> +++ b/drivers/firmware/efi/libstub/efi-stub-helper.c

[ ... ]

> @@ -72,6 +75,19 @@ efi_status_t efi_parse_options(char const *cmdline)
>  		if (!val && !strcmp(param, "--"))
>  			break;
> =20
> +#ifdef CONFIG_TCG_VTPM_PROXY_EFI
> +		if (!strcmp(param, "vtpm_proxy_elf")) {
> +			if (*efi_vtpm_proxy_path || !val ||
> +			    (*val !=3D '/' && *val !=3D '\\'))
> +				return EFI_INVALID_PARAMETER;
> +			len =3D strnlen(val, sizeof(efi_vtpm_proxy_path));
> +			if (len =3D=3D sizeof(efi_vtpm_proxy_path))
> +				return EFI_INVALID_PARAMETER;
> +			memcpy(efi_vtpm_proxy_path, val, len + 1);
> +			continue;
> +		}
> +#endif

[Severity: Low]
Does rejecting a non-empty efi_vtpm_proxy_path break command-line overrides
for vtpm_proxy_elf=3D?

With CONFIG_CMDLINE_BOOL and without CONFIG_CMDLINE_OVERRIDE,
efi_stub_entry() calls parse_options() on CONFIG_CMDLINE and then on the
bootloader command line, aborting boot on error.  A bootloader
vtpm_proxy_elf=3D then fails boot instead of overriding the built-in value.

[ ... ]

> diff --git a/drivers/firmware/efi/libstub/file.c b/drivers/firmware/efi/l=
ibstub/file.c
> index b2601e2846959..024fe8693ac7a 100644
> --- a/drivers/firmware/efi/libstub/file.c
> +++ b/drivers/firmware/efi/libstub/file.c

[ ... ]

> @@ -93,6 +91,80 @@ static efi_status_t efi_open_volume(efi_loaded_image_t=
 *image,
>  	return status;
>  }
> =20
> +#ifdef CONFIG_TCG_VTPM_PROXY_EFI
> +efi_status_t efi_vtpm_proxy_load(efi_loaded_image_t *image)
> +{
> +	static efi_guid_t guid =3D LINUX_EFI_VTPM_GUID;
> +	unsigned long max_chunk =3D efi_nochunk ? ULONG_MAX : EFI_READ_CHUNK_SI=
ZE;
> +	unsigned long size, addr, alloc_size;
> +	efi_file_protocol_t *volume, *file;
> +	struct linux_efi_vtpm *table;
> +	struct finfo fi;
> +	efi_status_t status;
> +	u8 secure_boot;
> +	u8 *data;
> +
> +	/* efi_get_secureboot() also honors shim's insecure mode. */
> +	size =3D sizeof(secure_boot);
> +	status =3D get_efi_var(L"SecureBoot", &EFI_GLOBAL_VARIABLE_GUID, NULL,
> +			     &size, &secure_boot);
> +	if (status !=3D EFI_SUCCESS || size !=3D sizeof(secure_boot) || secure_=
boot)
> +		return EFI_SECURITY_VIOLATION;

[Severity: High]
Does this reject UEFI firmware that does not implement Secure Boot?

On firmware without Secure Boot support (such as default non-Secure-Boot
OVMF/QEMU images), the SecureBoot variable does not exist and get_efi_var()
returns EFI_NOT_FOUND.  efi_vtpm_proxy_load() then returns
EFI_SECURITY_VIOLATION, causing efi_stub_entry() to abort boot.

It also ignores SetupMode =3D=3D 1 if SecureBoot is non-zero.  Calling
efi_get_secureboot_mode() directly handles both cases while still ignoring
shim's MokSBState insecure mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224122500.2024=
904-1-jarkko@kernel.org?part=3D8
