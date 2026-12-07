Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656788;
	b=HxIOJmPpx82Ngca/uEI1LwgYgqcVZbln/ZnqN+Tc4KQ1n2cqYsoumda3kTuzmeT5y3uV
	 5MOOzi+a7mt+tilryh+PEivX2zm6qeI2vrvsevENzMircEvym+AT7L05Hje7aXk2WScT3
	 Jf+c1a5u8TZ9FBf2l1sU5g3HYt28j6acVSS9KuwEibi2r1nLv+6anNOprRTlVlGbmO+B1
	 xlYJoa2itQaBUFdN00K3D5A2bGaDzEfX69nHsV7AMs9OnAwX72GMjpqUoZCncs33AOXnu
	 CYN+ktxUs+PEklGPkFVG9U1Mgnhkrp5s2/l/nxoaW84QTSN4ur0HneH+qeI81eHL66w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656788;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=dwI61Xz3VVKtwgPQWcoqlbVUvcwOZAYo5NvmmUeWwqk=;
	b=HfP5RaC6uDbCErBr0tdJ7ykei51RURqaWFWvpQ12Z5fqHRgq00pTuIn1lxkuvOBhN/xe
	 +IKIDvUqZ1e2QDhMj1wbw5ceFxj/O2b0WhjI+e87iRGU94KHgfnjV8Oyc10Sxh+0E8ZfN
	 DTjBJ9ojWBMahVEZqeJZT4PBfmAGxHQiVcOhDUL+E4Skflb6bW/vTQ8bBQWnEnZWL1qik
	 RGgXU122wkTI+HQOLIUoeczB/8EZNb4nxV2IIb+eLGkKiVFpcnElRf1zNn/fxcDZx8mvn
	 01WolHURECKCfBbF3kjDtQ8bj2VI2lBZK0lJVvPUhxdMoB8IWtwZI+lokmsM3xDPeHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLRtieww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFD8606A336;
	Mon,  7 Dec 2026 15:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLRtieww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3861F00936;
	Mon,  7 Dec 2026 15:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656787;
	bh=dwI61Xz3VVKtwgPQWcoqlbVUvcwOZAYo5NvmmUeWwqk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=MLRtieww9cBVJtMtuMI8PEtjzGqHZpq0+Hx0N448XOH0/P8ZdfAL5H9sE9l/mF5Xv
	 rEOKrPtW4303U4gUNBqDNJ/Pzk/KiP10rQkncCkYUCWKYnd7mqZtiE/V4MIE0xjgKQ
	 RAE5q/J3pP5ZhskoGPOIMkILepZQ7NAoZKtRbcmdfDKmxXaiERf4n8e24Dy/jZ9C3A
	 n4UdjM9acWjjfAjYXPf5tKKTcjTL9tbvQWiNSU9dRReAsc4XckmjGZiamyE0z3JXRp
	 xfm+QKDtAu7pxf3rXvlTy3AhEaz2dUNb/81/fh78+F0VsY+iMrcdJNXe0M2EyMAsVu
	 2UnpnpN4FzO0g==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 1C233198005A;
	Mon,  7 Dec 2026 10:19:45 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 10:19:45 -0500
X-ME-Sender: <xms:js4WayrfdNbi069z7qn_r2sFhTZT7kcB_15zDvh7xgiplrt3Pn9yNA>
    <xme:js4Wa7eUiVLHoxp0Z6EBr0v2rGVd0wAh9bO5SctCrYO1_COXKiYUgz9lYupfxgJgf
    yhHfE_0HN75Cfo8y7rjjNMzS7FKqYo74Q1qv7vj95DQyJtEef8Lu7Bf>
X-ME-Proxy-Cause: dmFkZTEKOZKKfMGUzRGfG+p7oNipVP5ZitXL31DcmfGtuhiRTN1hOdvO2xFIa/98MfdZqn
    AjFVEuok0RHon4rZkzRBCXm2fX3FkSsaFrJUSzAJb1wx1W180FkXTi+1gH0Q4Mz1uDS+ik
    aegyoHOZdmHyG+8Sjfm71rMxsUFp3y3QhrwZZV/by83LDT8jmamBdScLVdLNSHATmjemfw
    YZF3xm/rcazm5Ddd5gWQSvZG9oX9VNHASlYZ1bQK6pHw48h9LrzqM8LonCtQk6bfOIKGeg
    /b76nnUsFRLo2RVvPD71WQcTplgapJZzKzoECP501qd4E32EfdjrVCEdoEhndghur8FhTb
    992akedI1afY3D3eAN+MkZIHh/zbf/pfcwrF1DOJ1fcP25hgOeCAOg4skX63kvpNWmC99H
    LR4gcx8tsXXK2qTCeY3JMey5Bo8UDVuDkhc2CdeN8Fn86pi83gYYoMgEX+v5NRQAdJpgLv
    EqGzOMiQTaKrs69hIi3lMFN/TE/LfbEZcb7UuUd/+rQH9Uu/ovwABrXM9j6clEEZJ6IfpE
    OCFW2bnPLWqUvTBXP6erile0uvT6o/XumeCbhpGWv1oO25ooMxt7QKLNcijK8qTimNogCg
    IahMrwzcGo+ijU3BS0Ly1+mzjLVonqFS0bWHcLiH3a1J6HuYtNyH6RwLmj4A
X-ME-Proxy: <xmx:kc4Wa9Dqz0G1eL4GbeEe0fMg_movxVEI_kWVwWafNiysWWBg8QR6Jg>
    <xmx:kc4Wa2Oz48yR3-0dW4W6AY6NMjAb73O80jTmzKA120hwvQ1jlBhONQ>
    <xmx:kc4Wa_MFIhZg1tgi2JPYJPbZlfRhK2VffZqFDIdwvnxi_wqgmmsQCA>
    <xmx:kc4Wayt2AdGZh3AwVaR5k4GCVyqsVyvNugKyn6dWlpnJITBmQ6IjZA>
    <xmx:kc4Wa88RDdKjD96KGvrrPWRW8tJ3BVBtitTjQ2kS1CyzCAqvRKDTvAIy>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id ECD59F80093; Mon,  7 Dec 2026 10:19:41 -0500 (EST)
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
Date: Mon, 07 Dec 2026 16:19:20 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H . Peter Anvin" <hpa@zytor.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Tom Lendacky" <thomas.lendacky@amd.com>,
 "Rick Edgecombe" <rick.p.edgecombe@intel.com>,
 "Pankaj Gupta" <pankaj.gupta@amd.com>, linux-efi@vger.kernel.org,
 linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, stable@vger.kernel.org
Message-Id: <f7fdb01a-5dcc-4d60-beec-9ba4f5517ad5@app.fastmail.com>
In-Reply-To: <awggd5bP1Yg7qgRQ@shutemov.name>
References: <20261125173338.1250080-1-kas@kernel.org>
 <2c075daa-978b-4efc-bb36-736909ec5ff6@app.fastmail.com>
 <awggd5bP1Yg7qgRQ@shutemov.name>
Subject: Re: [PATCH] x86/efi: Handle EFI_UNACCEPTED_MEMORY in do_add_efi_memmap()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, 26 Nov 2026, at 13:06, Kiryl Shutsemau (Meta) wrote:
> On Thu, Nov 26, 2026 at 12:29:30PM +0100, Ard Biesheuvel wrote:
>> 
>> 
>> On Wed, 25 Nov 2026, at 18:33, Kiryl Shutsemau (Meta) wrote:
>> > The EFI stub reports unaccepted memory to the kernel as E820 RAM.
>> > do_add_efi_memmap() has no case for EFI_UNACCEPTED_MEMORY and adds the
>> > same range again as E820_TYPE_RESERVED. e820__update_table() resolves
>> > the overlap in favour of the reserved type, so the kernel never uses
>> > the range.
>> >
>> > do_add_efi_memmap() runs when soft reservation is enabled and the
>> > firmware marks any conventional memory EFI_MEMORY_SP; that takes no
>> > command-line option. It also runs with the add_efi_memmap boot
>> > parameter. A TDX or SEV-SNP guest booted either way loses the memory the
>> > firmware left unaccepted, and it does not show up in MemTotal.
>> >
>> > Add unaccepted memory as RAM, as the stub does. Without
>> > CONFIG_UNACCEPTED_MEMORY the kernel cannot accept it, so keep it
>> > reserved there.
>> >
>> > Fixes: 745e3ed85f71 ("efi/libstub: Implement support for unaccepted memory")
>> > Reported-by: Mike Rapoport <rppt@kernel.org>
>> > Cc: stable@vger.kernel.org
>> > Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
>> > ---
>> > Build-tested only, with and without CONFIG_UNACCEPTED_MEMORY.
>> >
>> >  arch/x86/platform/efi/efi.c | 6 ++++++
>> >  1 file changed, 6 insertions(+)
>> >
>> 
>> Reviewed-by: Ard Biesheuvel <ardb@kernel.org>
>> 
>> I can take this via efi/urgent if desired.
>
> It is not urgent on my part. It can wait the next merge window, unless
> someone else needs it now.
>

I've queued this up for v7.5
