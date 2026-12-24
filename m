Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116116;
	b=yQy2z+w5lex8KoaoaOM9YhjWK7Xhj38rfh+JAwrQX19ExVpzOZqa0gq5v24l4IP6T9Yp
	 za1t+LNlW94Ttb8UgNRzQdwvTOs6x46eMHe6DZ2hgUvKkj5oe5yHD47JyR7q5vydZtf/x
	 c/fzNAFbXwiQnSYHTv5vpiI7NguFoWzIvFlRIysl0d59igl+GCu4etN2jUf2FLnVXnrvg
	 P9Un2S8pbEQFyKm7Y7Ru/lLNXn42kJh56NrxS6RB99lEz6/SVnHi7aFZ8GEh8EucvYQx3
	 1MI3Yy5kzP+yb1sdVHGaWyVdqGYomrcvhuFw9IMcSKkf3It7KKZ4f6Mk6qWtGkEz2AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XGJiSHU1dcwwB9d2cxB6/g5zC6C6SzXPys8FcwLwe9M=;
	b=qrrBEQCmejBjGsNus0qDwKF1Ef9RfXjve8hbyvzuW7MCOvKOIOdvESn/xc+88C89bdbv
	 Q3oHpPUmVSWH//a3yAe8vWzWNZPVPMbI/i83KPqaAUZ1RNv10utSix4SxnKhv/buUqDFh
	 D/wNWDnj5yxaT3l/N8DKHJot/SaWTKHTL4UQLNBz78FeDly2Kk3WGk4EXwZWLXe11msAw
	 LTjf/INgfoJg9PXmsWA+Es8VZ7HqpiW2IcAO+q+owQoaR0GuKW65JYKG+BuPPUlBSQABR
	 Ul8qwMY6OQIH3y1TVoshTeT3vWKodlVsl3m0CUu/dL0wlRaNHInHST0TNWAKvZAIiZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ke6laY6U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19973606A686
	for <linux-efi@vger.kernel.org>; Thu, 24 Dec 2026 12:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ke6laY6U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 367F61F000DA;
	Thu, 24 Dec 2026 12:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116115;
	bh=XGJiSHU1dcwwB9d2cxB6/g5zC6C6SzXPys8FcwLwe9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ke6laY6UB4fYPFONzvajSYktmJXix03thMSKiIXfVXFAEFczLWaaYu1l+l+gtCwWk
	 LJ4byOVJtMyfF+IBZdyUqE1t740b4aMyyIejKPM6pPuhi2+/x9zdCPk4elMRytoKZl
	 nhXg8Kw3KRNgn6sQI3h9Eohqg1PGnN5pGHyoLlrTzWA/phW4hF8aPrTfXnEp/rKZhe
	 OcggzSwlj5v8P5sJX7v0KffUneIH6jotb90aZIBWxdXkSblFeagit+/eOCwPlY8HMW
	 9eR7m3R6DymEh23vTp24hnjTXJgFxthn4QbbyFAfCk+LojkF8Eu9TvZv7UniTFEUiX
	 7M5NYiglxJpaQ==
Message-ID: <sashiko-outbox-287324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 09/10] x86/efi: Reserve the pages allocated by
 efi_vtpm_proxy_load()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: "David Howells" <dhowells@redhat.com>, "Eric Biggers" <ebiggers@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul Moore" <paul@paul-moore.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Stefan Berger" <stefanb@linux.ibm.com>, linux-efi@vger.kernel.org, x86@kernel.org
In-Reply-To: <20261224122500.2024904-10-jarkko@kernel.org>
References: <20261224122500.2024904-1-jarkko@kernel.org>
 <20261224122500.2024904-10-jarkko@kernel.org>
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
Date: Thu, 24 Dec 2026 12:41:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/efi: missing vtpm_phys in efi_tables breaks
  reserve_vtpm() under AMD SME
- [Low] x86/efi: missing documentation for vtpm_proxy_elf early boot
  parameter
--

commit 7a1cbd38f83680ceadff107c40cc229bdcbb0e7d
Author: Jarkko Sakkinen <jarkko@kernel.org>

x86/efi: Reserve the pages allocated by efi_vtpm_proxy_load()

This commit parses the vtpm_proxy_elf early boot parameter, records the
LINUX_EFI_VTPM_GUID configuration table address, and reserves its
EFI_LOADER_DATA pages via memblock_reserve_kern() during efi_init().  It
also marks LINUX_EFI_VTPM_GUID unusable across kexec.

> diff --git a/arch/x86/platform/efi/efi.c b/arch/x86/platform/efi/efi.c
> index fd4a5b35d2497..f7d08b5d826ce 100644
> --- a/arch/x86/platform/efi/efi.c
> +++ b/arch/x86/platform/efi/efi.c
> @@ -58,7 +58,58 @@ static unsigned long efi_runtime, efi_nr_tables;
> =20
>  unsigned long efi_fw_vendor, efi_config_table;
> =20
> +#ifdef CONFIG_TCG_VTPM_PROXY_EFI
> +static unsigned long vtpm_phys __initdata =3D EFI_INVALID_TABLE_ADDR;
> +static bool vtpm_requested __initdata;
> +struct efi_vtpm_image efi_vtpm __initdata;
> +
> +static int __init parse_vtpm(char *arg)
> +{
> +	vtpm_requested =3D arg && *arg;
> +	return 0;
> +}
> +early_param("vtpm_proxy_elf", parse_vtpm);

[Severity: Low]
Should the new vtpm_proxy_elf early boot parameter be documented in
Documentation/admin-guide/kernel-parameters.txt (or, if it is
CONFIG_DEBUG_KERNEL-only, in a comment near its definition)?

> +
> +static int __init reserve_vtpm(void)
> +{
> +	struct linux_efi_vtpm *table;
> +	efi_memory_desc_t md;
> +	size_t size, len;
> +	int rc;
> +
> +	if (boot_params.secure_boot !=3D efi_secureboot_mode_disabled ||
> +	    !PAGE_ALIGNED(vtpm_phys) || efi_mem_desc_lookup(vtpm_phys, &md) ||
> +	    md.type !=3D EFI_LOADER_DATA)
> +		return -EINVAL;
> +
> +	table =3D early_memremap(vtpm_phys, sizeof(*table));
> +	if (!table)
> +		return -ENOMEM;
> +	size =3D table->size;
> +	early_memunmap(table, sizeof(*table));

[Severity: Medium]
Can early_memremap() read ciphertext garbage for table->size under AMD
SME?

The EFI stub allocates struct linux_efi_vtpm from EFI_LOADER_DATA before
host memory encryption is enabled, so it sits unencrypted in RAM.  Under
CC_ATTR_HOST_MEM_ENCRYPT, early_memremap_pgprot_adjust() only maps
EFI_LOADER_DATA decrypted if efi_is_table_address() finds it.

Because &vtpm_phys is missing from efi_tables[], table->size is read
through an encrypted mapping and reserve_vtpm() either fails with -EINVAL
or reserves the wrong range up to EFI_VTPM_MAX_SIZE.

Adding &vtpm_phys to efi_tables[] also requires removing __initdata from
vtpm_phys, since non-__init efi_is_table_address() dereferences
efi_tables[] at runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224122500.2024=
904-1-jarkko@kernel.org?part=3D9
