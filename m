Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955442;
	b=5r84zxo3uLWZmNFH5l9q9bVsOnJUnRgJFnY+WIhrIxo19+94dZQIDeri38lagfzkpk+6
	 nf5Pd5grYMoSSXlSkdL36BdbsPEJTm6XcB76SQ5C7PLZFPRo5ssEAZr5sGicKILL/1GoA
	 6aTtMwC8sG8njF6iQ6cjL3SWNf/vD+H5v9wlozKV/b2f339HOa7ZA+lHGQ+EEYLwW8bon
	 saA+ACkcoapmvypnJIVUafg82CCFWW5caL4Dexxyj9DVFjIVfdw+vLnrtJWydIvowJ8CL
	 PFy3T40HjnwFyeoPbDwHz5z3S0VYq3xe73RhH/O92WSluu/mELpF0z+ye5RMB25UO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955442;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=8U7kpuAy/QpNPl7KNTSpG5ZbMZ6vCctnX6T7KEKY9lM=;
	b=RF5MMLbBB4FPjmdJlGCoKrpchwx2F0hcXXYIQNWSQlZE5/QyZ2RCRAmIkit/OADSFpuV
	 IzhKgfC2a8vtxbrg7hwqbuBW1Qte3SIqDUabUMEu0gLBPmGl4vf1CEV4i669qrPzXn07X
	 K1+/dI7O4jZvZ12jGsCUhakTZHywlBZTODOUHol6lj+voecv38J3XoiJoUB0DUA8oUfps
	 MSk4IdNCsMhEEcu3+hMlidUA9kYUNo5OlxSS6qBhnvunIWnNxeZizr0PvjBiARjMC2va/
	 mqfa26kmppclTHKRCTo/0rmuGJJ6175jxcYnyLZY01Xo0ClLRWsFBOYKLoXAUCEr4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvOeW5eh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CC0606A333;
	Tue, 22 Dec 2026 16:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvOeW5eh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91121F000DB;
	Tue, 22 Dec 2026 16:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955442;
	bh=8U7kpuAy/QpNPl7KNTSpG5ZbMZ6vCctnX6T7KEKY9lM=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=bvOeW5ehlxLAXD/R1M4Aqo90oUudox/s/k4BKpTvMqOjlFtPJAP83CzbTEv6dfCTM
	 dSvnyYi1sbw7rT2hDaFoHkIO3JNEcFn+zBmnXyRfs3yURZUJvC6PoN4h8FSP6I30t2
	 ZAAhgQWtxeTEB5iE670JUjpabhrExeyJ+kxJoMB6XnbDXWoJtLc9SEV4oFxW9VZ4HA
	 DmNla0M1QI3kXSMr25uaA/HG0EXI6eDcdCKkgbdTGdhyafn9sv7xzcu7SwdPffYnhl
	 4wC2nE9qJbE1z2Zy4RFjqxSviOMxXKkf976mF6Rcfp9PXNyLUS6BCPSr26v2yAcGi7
	 mceujh7YA6Rrg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id C2F52198003A;
	Tue, 22 Dec 2026 11:03:59 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 11:03:59 -0500
X-ME-Sender: <xms:bZ8qa53_totOsCQI2tKsFUkgLRi02uJGo5dPvtb5IAoZ6S78GpcrBQ>
    <xme:bZ8qa6633Iy2H4Uiles-uVRNbcMfh_8OjfCqZTQQgWPq2kWWL_LjXDQzAR88lDmjj
    n--EsnMgYv-iW1p8svm_yLrbSwh2P6AqvbvsImp6YEKyDM0cirO33od>
X-ME-Proxy-Cause: dmFkZTE6Gc+27R5HQg0N/VMb4VFHQf3Rg+jaSsqWBA7LmSfU0Z5PvG9U3p/cqU/KK6mnZs
    CgaB66Y6fWVHzumbJnNJaypznJrQuw2LPyFOMzRdtWByO5M11QVEUSxRDKuqijYWLvgLo8
    kezFrCspMufPWR+pn87ZQg+NFSR1YUi5yk/qimYz5JorUkt3Z4q4QS3x0crIw0k69ViEkS
    mUaobeVqfQY2Qh7bLnZLS02lXNdDfM9pgEu78qDF+GKWNkVpT8O/52xW7cN8vhcitg5M8U
    tK1aBUcTBh4ioBAjJ0YeIL69jfFqlr1y+Iw6jq27OIHB5Fva3CJtj18l3LdmllvIZzOHRY
    v9oyt7tmqRsEUyDnoTjzO6vorf9A9RnSD/nl1xX5X8mPKg7DVcpUF0TsWlHykZu4uRnqeh
    aerCDPB0vIz5YjyXrzNnGPJkuzXoTEBscYqDMBIlSXHluTHum/8OJ/w1Y+T4Gjr+AWFDkC
    VlrHWYKY6vYiq9JBW0/d0mO/U7j5H+D5B2xB7Mj3toId5uMg1PsVD+fyo6k0dBXdLCv0lc
    30CXver9wQ/vxatWTa6yav4Q2jmuSYXzHZuDjz+gGohoubUXbo2oYUTXNeNsDf0NKEMEtT
    J/FaBgqrQSEouy1+p/uVGmOJRfcCamU4Lh0cy0Lx1H76RrCR0cPdziC7UFuQ
X-ME-Proxy: <xmx:b58qaxa_zLbAmjzujeYbmmVm7nx3OI8t50aHs-liFsLF5k8tD9rQSA>
    <xmx:b58qa59d0TdaUqCMmfJpgYPPskuZxd6_aQxJvCQGqkE_JJFVrm0O9g>
    <xmx:b58qazNNYFWhD-uPntDd3iPoijytJ-hefR0WCedoJkrBx0Os9fTR3A>
    <xmx:b58qa2GCX2876amQUp4E8A88mBE21GU5ynYEiFTOw4uDny4Mm5MCfQ>
    <xmx:b58qaxy30lPcXKACis11ej__blguuURcB_5NRae8HSL7ZsB2rtSMYd0U>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6EB1FF80093; Tue, 22 Dec 2026 11:03:57 -0500 (EST)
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
Date: Tue, 22 Dec 2026 17:03:36 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: zillowez@proton.me, x86@kernel.org
Cc: "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>,
 "H . Peter Anvin" <hpa@zytor.com>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-Id: <5e819918-bc00-4dff-add8-893a231257f4@app.fastmail.com>
In-Reply-To: <20261222-x86-efi-mixed-fixes-v1-0-80ec5efaa978@proton.me>
References: <20261222-x86-efi-mixed-fixes-v1-0-80ec5efaa978@proton.me>
Subject: Re: [PATCH 0/2] x86/efi: Fix mixed mode boot with RAM above 4 GiB
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Tue, 22 Dec 2026, at 15:43, Zaid Al Shareef via B4 Relay wrote:
> A 64-bit kernel booted by 32-bit EFI firmware (mixed mode) can hang or
> crash early, with a black screen, when the machine has RAM above 4 GiB.
> There are two independent causes, both of them a physical address that
> the 32-bit firmware only gets the low half of:
>
>  - the memory map passed to SetVirtualAddressMap() can be allocated above
>    4 GiB (patch 1);
>  - KASLR in the decompressor can place the kernel, and with it the
>    trampoline the firmware returns to, above 4 GiB when the boot loader
>    does not go through the EFI stub (patch 2).
>
> Both were found while debugging why a distribution's ISO did not boot in
> QEMU with IA32 OVMF. I have not reproduced either on real hardware.
>
> Testing: with both patches on 7.3.9, the ISO booted 4 out of 4 times in
> that test. The patches apply unchanged to v7.4, on which this series is
> based, but I have not booted v7.4 with them.
>
> An AI coding assistant (Claude Opus 5.5 in Claude Code) helped to find the
> causes and to write the patches, as each changelog says.
>
> Signed-off-by: Zaid Al Shareef <zillowez@proton.me>
> ---
> Zaid Al Shareef (2):
>       x86/efi: Allocate the runtime memory map below 4 GiB in mixed mode
>       x86/boot/KASLR: Keep the kernel below 4 GiB on 32-bit EFI firmware
>

Thanks for the patches.

However, this issue only exists in artificial scenarios on virtual machines,
where you would arguably prefer 64 bit firmware anyway. Real, crippled 64-bit
machines shipping with 32-bit Windows would never have enough memory to hit
this.

So I don't think we should merge this.



