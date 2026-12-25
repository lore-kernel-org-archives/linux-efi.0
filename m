Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197389;
	b=EbTT9u1AwCjBA2NRKH1TXpAJXUWs7pKn+Ki47G6Xbi4DoIbyMUiGRVsiBoWfbbmJN2/j
	 z1uuUl3yvHDkyDWNF4DI2iJ8XkuBGYXWsNogivyGtdAyABxo9rpIC/EEb32uR9v8Zt76j
	 G2sRZ8gADJDhqlJpHose58Zg4rfRicXIZ1YaTRTr2aovyS8LV/Cf+qxAH1VrhoDTYr/hE
	 7ortHF3Ouy2F/G8Jsl9vrPGdCRqdydxHTRd62RJzyXE5vEjsJVRFs8QdwCZRljRMbnLX1
	 T/Z9l2RtlTDdc7nLPHDGrU2DUwNis/MQvmuvU6pgWnsVu7pPHcHRrT+ao0Xz/QJeQog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197389;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=47pCwmwi1/KQuWzHbs9Pd7WsxxTRsVChHISRTVi5/Ls=;
	b=waT6J2CPEQNEbDI4dPttqURKAJGzYfrY55jJ+5BzEUJh/ZjbplcQi399ntrp1TFkGWjs
	 6PFBTjTgV/UuhfLOJH1dLkGRRGro2LSfkMEWW1aCStr/6Nqc1CWqJu/GY2nTKnB2yVfrn
	 raYPasWMQ6EOVgBwNfKlRziUe7ufgBsSMt6K+N31ezMR+/vCaVCwvijdsA2cdRH2GC/1g
	 UjgRlfD85M1GTJTqyNgI5rhFekIVIyC/irHxDfbL3Ch+uAYh3FfPxi758ars5SR4x7hXV
	 32JPizZ87fljL6hA3s4oxBXRaS7v3oG/xYeRIZewI5k3i9LW5H4Ojw40fb6UUPm0kJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGF8gv56;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC0A606A31A
	for <linux-efi@vger.kernel.org>; Fri, 25 Dec 2026 11:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGF8gv56
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AECBC1F000DA;
	Fri, 25 Dec 2026 11:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798197388;
	bh=47pCwmwi1/KQuWzHbs9Pd7WsxxTRsVChHISRTVi5/Ls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oGF8gv56b8HtsvaI+NEhALPPNZSjIr/au3gYSdLx42qbsZcJmrEZDw1vgaTCfCnWN
	 91uItbBCDb1ghoNQhGWh+/Pptgf0qvIZB1Xdok3T/WOAxnuq3Kfuv7rgFUL2oyiOyg
	 4UzH88Xp9cO1hPqdpsbhIf+Vew8HKQEIRQHJ8zXQjBc6tdhs1JKfMKJ6dPyNzdU3Sj
	 iO0r0W/SN7lApcH4xQQxSjnJ6AMD7/Hjt+iYM6rLLFAn+zCFrnBcWft+iLZ+Dmn0En
	 +Do4C0cfaKh1qJbbDVBKBzXY81yxKRahntbGghKu8p5qXeqvV7wPn9Yg8dvU1tNofz
	 vlkG1BBO3HyLw==
Message-ID: <sashiko-outbox-288184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] efi/apple-properties: bound property counts and lengths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>, ardb@kernel.org
Cc: ilias.apalodimas@linaro.org, linux-efi@vger.kernel.org
In-Reply-To: <20261225110653.158500-1-shawnq1@163.com>
References: <20261225110653.158500-1-shawnq1@163.com>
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
Date: Fri, 25 Dec 2026 11:16:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] efi/apple-properties: missing Signed-off-by trailer in commit
  message
- [Medium] efi/apple-properties: underflow in unmarshal_devices()
  bypasses bound
- [Low] efi/apple-properties: off-by-one loop bound in
  unmarshal_devices()
--

commit efeb855e8399f695f4223e2fa6caac173a157b16
Author: Shawn Shao <shawnq1@163.com>

> efi/apple-properties: bound property counts and lengths
>
> Apple EFI device records contain a firmware-provided u32 property count.
> Adding one to UINT_MAX wraps before allocation, after which unmarshalling
> still iterates the original count and writes through the zero-sized entry
> array. Record and setup_data length additions can also wrap on 32-bit x86.
>
> Bound the property count by the remaining bytes before allocating entries.
> Use checked additions for record and setup_data sizes and subtraction-safe
> checks for key/value lengths so malformed setup data is rejected first.
>
> Fixes: 58c5475aba67 ("x86/efi: Retrieve and assign Apple device propertie=
s")

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by
Documentation/process/submitting-patches.rst.

> diff --git a/drivers/firmware/efi/apple-properties.c b/drivers/firmware/e=
fi/apple-properties.c
> index f401a04edf4c7..aa9729632bf5c 100644
> --- a/drivers/firmware/efi/apple-properties.c
> +++ b/drivers/firmware/efi/apple-properties.c

[ ... ]

> @@ -119,15 +125,17 @@ static int __init unmarshal_devices(struct properti=
es_header *properties)
>  {
>  	size_t offset =3D offsetof(struct properties_header, dev_header[0]);
> =20
> -	while (offset + sizeof(struct dev_header) < properties->len) {
> +	while (offset <=3D properties->len &&
> +	       properties->len - offset >=3D sizeof(struct dev_header)) {
>  		struct dev_header *dev_header =3D (void *)properties + offset;
>  		struct property_entry *entry =3D NULL;
>  		const struct efi_dev_path *ptr;
>  		struct device *dev;
> -		size_t len;
> +		size_t end, len;
>  		int ret, i;
> =20
> -		if (offset + dev_header->len > properties->len ||
> +		if (check_add_overflow(offset, (size_t)dev_header->len, &end) ||
> +		    end > properties->len ||
>  		    dev_header->len <=3D sizeof(*dev_header)) {
>  			pr_err("invalid len in dev_header at %#zx\n", offset);
>  			return -EINVAL;

[Severity: Low]
Should this loop condition use strict > instead of >=3D?

When properties->len - offset equals sizeof(struct dev_header), no
dev_header->len can satisfy both dev_header->len > sizeof(*dev_header) and
end <=3D properties->len, so unmarshal_devices() logs an error and returns
-EINVAL instead of exiting cleanly as before.

> @@ -146,6 +154,14 @@ static int __init unmarshal_devices(struct propertie=
s_header *properties)
>  			goto skip_device;
>  		}
> =20
> +		len =3D dev_header->len - ((u8 *)ptr - (u8 *)dev_header);
> +		if (dev_header->prop_count > len /
> +		    (sizeof(u32) + sizeof(efi_char16_t) + sizeof(u32))) {
> +			dev_err(dev, "invalid property count %u\n",
> +				dev_header->prop_count);
> +			goto skip_device;
> +		}
> +
>  		entry =3D kzalloc_objs(*entry, dev_header->prop_count + 1);
>  		if (!entry) {
>  			dev_err(dev, "cannot allocate properties\n");

[Severity: Medium]
Can this subtraction underflow len and bypass the prop_count bound check?

efi_get_device_by_path() advances *node before reading the length to
subtract from *len:

drivers/firmware/efi/dev-path-parser.c:efi_get_device_by_path() {
    ...
		*node  =3D (void *)*node + (*node)->header.length;
		*len  -=3D (*node)->header.length;
    ...
}

This reads the next node's length instead of the consumed node's (including
a 2-byte out-of-bounds read past the end node) and can advance ptr past
dev_header + dev_header->len while still returning a valid device.

On 64-bit x86, len then underflows near SIZE_MAX so prop_count =3D=3D UINT_=
MAX
passes the bound check, wraps dev_header->prop_count + 1 to 0 in
kzalloc_objs(), and lets unmarshal_key_value_pairs() underflow remaining
and write through ZERO_SIZE_PTR.

Checking for subtraction underflow here (for example with
check_sub_overflow()) and capturing the node length before advancing *node
in efi_get_device_by_path() would close this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225110653.1585=
00-1-shawnq1@163.com?part=3D1
