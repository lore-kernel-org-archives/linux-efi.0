Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657841;
	b=YeeXo8ucSYeYhSMykcSUpegcNZ0RAGO/D8E2COKKyK4yTeIcUNOIOoUcTaZFTrjTtVD6
	 Y8iXjrwIS8mMPv6RjjE04Wk2znuBA1QZj2j0UgDjw0G9qVNB5Cmq0aKdh2PFnuRa0ICKO
	 pILsoLmSGatJ0yGsPg0Dw6SRFbdFyCVXO2sAz9jexPbKv9DbvVDzEJhhRVLr9JTPEpI8i
	 rlGdmA/+nW6PskoaDMbHr1MPovKad43YOAe6tEF9iw4mkpn+u8BRpvYlMicsGC4tVtkd8
	 nRVT7G/Ne6tvTJn53GCp2wmOF814lKGaSlJawKvcypsiBzZDWVQrjen05ri0GOdAdeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657841;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=XXwqxTsAOGFj0LwUUI2z7WeumYxDVQgUTk4LP3DbYrQ=;
	b=QUR05ur1OBY5fud+PNGgfbe0lAVyq+ksyWS6CmAkrfsulk1GqpVTxAA4a0nWrNJ4Lbsz
	 l83vcQJAHjK4lfe7Ej3nC7xr5/OapUWTMBJOQLm1L/7jbNLHvs+JZAl24+usyavpvTqgr
	 dnlrNt06c8LHeiJaOdqQaSl0HG4OHpncVtONIn0hgiDY4GsPg0tDSpjuDIM+BkOH4hQyv
	 86t5efvMsMMgqhQG4iPUyAQmVRwkhZHQaGH+MhCBq+rOaQmPD1KhJ2aSPbuiF2J2f3CJu
	 1bXL2gFxK+UXV9v05jfv/uIv5lkwcFHVh2W+qPygvVvPHqMiJMvd36Z6JPIeninkhGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVdk88mm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A5D606A33C
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 15:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVdk88mm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAC481F00936;
	Mon,  7 Dec 2026 15:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657841;
	bh=XXwqxTsAOGFj0LwUUI2z7WeumYxDVQgUTk4LP3DbYrQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jVdk88mm6qdVCk6KOJMdmh+IAlKYjnSVk5EQHPofk3/r/WM0wNVF+QIJu7xWB3T/P
	 7t7DitEyirGK1dl1vjkvjUQnGExSgD5Dt0GR6jeIkLPaPstjFWjYuPRX4cdy1+h6Vb
	 h1DCMvi7Nm/18XEXc+tEnV9G+rJQyR0e7ZZNutwB3lRlFSxzgcyaBwhNUI683yZEBo
	 L8IUF+8KminTZcUC3jg8PYrOgFnDxJQWF7gyXpJodQGmApCoFmD0AW2YrHXOSpjjrJ
	 Ft4sLdaAA4nP20Dl3bifc84eVQBa9T3+6lJi52P3npFOIIE4FU6dm2nm0pjPLSk3k1
	 Ea4/1HB+6Pb6w==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 413C7198003A;
	Mon,  7 Dec 2026 10:37:19 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 10:37:19 -0500
X-ME-Sender: <xms:rNIWa8VPFq8AEOvjTrmlnqsBE32YtanJPTDLEkIRnyzgYO3X6WDpww>
    <xme:rNIWa7bIVdPz5-WOTOssnJritbNMOBj8txe6pbD7VXohGqhLKwgcpIoVRUMQhKXMF
    yBC1IBls23tuVPLc8RK6XdpZWH-jQeEzmuCESz61pzjk7OgpZ6gIRSs>
X-ME-Proxy-Cause: dmFkZTF+5KfV/BxeoTvhjw0WFJThpfeEktz1s0JxXALD6trOwwSQTuGmN1QnrjTbjtc5yu
    SvJLTO8NdH5WBrHWLKyJ6k/Ix0yK7iaOr3oKa0REIq3YpBgLGCIYJm1eOFObL8TWqf1fd/
    i5NnSiey86/GuUoMfMJFBzHYy/EUGOoxdOFJnZ9+iI95AidbwynsSk5aQ4UCDmg9DCEQg1
    IcT7vMBjT/kESmAoZjt2h1hsJzBZ55HSqRhBVGNr6gLpwid/zbZqNzLj099za4rbxNWu+Y
    PuVGnD88g2Le2L2SFVOAgvdOnnWcfTW4zESJJgyOhHHHmIaFQ8wj31oESa8lXVjm41DQZH
    VHx+rQ4MX0iLQSeEm2uU86s3qZmQn+bDWlAXVilbeyII31P3oo4XCVR5TJh7y99tpOlYGp
    dYrn+wG70neHa2ZkJtj+fHGTdF8OpKUAg+m26lnMWS+9u924+9c1T1Bew0U+deFxO5WZ2P
    ijvCd4wB4NE4tXHpZ2x9b7KX8Pyo4gZd6E4rpj0OmD+LL2ZS4nn8c1IOWMXYZyo+BOCyHJ
    Zo27EJv9Cw6xYaZi9hhN4RdQIrz4KYFKEFHb4tRL1Krrzey1GZOuFKWAmTgTJRg6QivYWW
    hYXADTvwnHv45Ds2shvu9sx4pPlljXY1XOJOcGeoLn1blzSU6GSjLAuT680Q
X-ME-Proxy: <xmx:r9IWa3clKEH00XDCuZw-uRycnWawEf-IzFPcyUAo_ftA4A8c300qqA>
    <xmx:r9IWa5BIpkiH1Of3Ln1TNYlFcVT1rNrb41jOCeYQnSH80goJZyLAgA>
    <xmx:r9IWa75-D-FqUwLR-r4vstnpcVtcJEWTZczuZDsb0tBBcmk-dRjp2g>
    <xmx:r9IWayfoTY0RG3E2VakGaUEYzfHx8WDd4hy0A1mCag6m9BdVI7RH6A>
    <xmx:r9IWaxt5PUUGZmLhFZKWIl8oVE7gJ1MyAfAnTT7UB3BUk-NWdFcl1z_I>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 9DCD0F8009D; Mon,  7 Dec 2026 10:37:16 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 16:36:56 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Jaehee Park" <jaehee3park@gmail.com>
Cc: "Sebastien WENSKE" <sebastien@wenske.fr>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>, dave.hansen@linux.intel.com,
 x86@kernel.org, "H . Peter Anvin" <hpa@zytor.com>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <b36bfe77-7f84-46d2-9b9b-87f32585f32c@app.fastmail.com>
In-Reply-To: <20261022153954.51577-1-jaehee3park@gmail.com>
References: <20261012133712.618913-1-sebastien@wenske.fr>
 <20261022153954.51577-1-jaehee3park@gmail.com>
Subject: Re: [PATCH] x86/efi: Drop stale INITRD table entry on kexec boot
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, 22 Oct 2026, at 17:39, Jaehee Park wrote:
> From: Jaehee Park <jpark@coreweave.com>
>
> The EFI stub allocates the INITRD configuration table in EFI_LOADER_DATA
> memory. That memory can be reused after boot, but the configuration table
> entry pointing to it survives kexec.
>
> When a kexec'd kernel consumes the stale entry, efi_config_parse_tables()
> clears the base and size fields at the old table address. If the new
> initramfs occupies that memory, this overwrites 16 bytes of compressed
> data and prevents the capture kernel from unpacking its initramfs.
>
> Invalidate the INITRD entry when reusing the EFI configuration tables on
> x86. Kexec supplies the new initrd through boot_params, so the capture
> kernel does not need the old table.
>
> Fixes: 6e62d1c6f2c7 ("efi: Wipe INITRD config table from memory after 
> consumption")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jaehee Park <jpark@coreweave.com>
> ---
> Hi Ard, Sebastien,
>
> I independently diagnosed and locally fixed this issue on October 6
> while debugging kdump on an x86_64 L40S system. I was preparing to submit
> my fix after internal review and found your October 12 proposal.
>
> In my case, the stale INITRD table address overlapped the capture
> initramfs. The capture kernel reported:
>
>   Initramfs unpacking failed: ZSTD-compressed data is corrupt
>   Failed to execute /init (error -2)
>   Kernel panic - not syncing: No working init found.
>
> My local fix invalidates the inherited INITRD entry in efi_reuse_config()
> instead of changing the stub allocation. With that fix, the capture
> initramfs checksum remained unchanged through successful unpacking and
> kdump saved a crash dump.
>
> The tested version also removed the data->smbios early return. I have
> left that change out of this submission to keep the initial patch small.
> This reduced version has not been boot-tested separately. It retains
> the existing SMBIOS guard, so it does not cover SMBIOS3-only systems.
> Would you prefer handling that guard as part of this fix?
>
> Would invalidating the inherited entry also be useful when kexec boots
> from a kernel whose stub allocated the table in EFI_LOADER_DATA? The
> allocation change appears to address the lifetime at its source, while
> this change prevents the incoming x86 kernel from consuming a stale
> entry created by an older kernel.
>
> I have not tested the ACPI reclaim patch, so I am not offering a
> Tested-by for that patch.
>
> Thanks,
> Jaehee
>
>  arch/x86/platform/efi/quirks.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>

This should be fixed in v7.4-rc6 by

6863183e8b65 x86/efi: Disregard the INITRD and MEMATTR config tables after kexec

> diff --git a/arch/x86/platform/efi/quirks.c b/arch/x86/platform/efi/quirks.c
> --- a/arch/x86/platform/efi/quirks.c
> +++ b/arch/x86/platform/efi/quirks.c
> @@ -615,6 +615,13 @@
>  		if (!efi_guidcmp(guid, EFI_MEMORY_ATTRIBUTES_TABLE_GUID))
>  			((efi_config_table_64_t *)p)->table = EFI_INVALID_TABLE_ADDR;
> 
> +		/*
> +		 * The EFI stub allocated this table in loader data, which may
> +		 * have been reused. Kexec passes its initrd in boot_params.
> +		 */
> +		if (!efi_guidcmp(guid, LINUX_EFI_INITRD_MEDIA_GUID))
> +			((efi_config_table_64_t *)p)->table = EFI_INVALID_TABLE_ADDR;
> +
>  		p += sz;
>  	}
>  	early_memunmap(tablep, nr_tables * sz);
>
> base-commit: 7be4bc52fd9e0e55dc9a2e0232b89427d2c4b614
> -- 
> 2.54.0
