Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969285;
	b=r1Jnu8mSj33qfBTAFVEH1GXkdhIdj36iNhUcEYM515dzi52ikE5M+Ria0LeSjI1lyAI7
	 gkuTWdnUGIy9b3iyuGwk0OPp8KgqUIRnVl2XQIB93Q29S3qshdgyesgvNvqbavqCxo29n
	 RaM51zoi/bSpsgbWgyQ9AZroD5T6jKm4ZPNtRkW3aA++j7YCwmbNnke3vFDQZcVqia43g
	 omFuh1HPvSdzWVnY9A9Ra6e1KeWQSUhiqiF5teUXPO4pRnpDcbrUOt/IVRA0d9rxivFvD
	 Oh+SQFwt2LD5lULK9y9alB3MuHOVPaaKO0FWOl2kVPXwy3Q6gi1qacXY8nBwLov/WGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969285;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8x6UTThseOUv0iaB8FhyzIpSbsOdteGYFNWmROO9EVc=;
	b=3fSlhuJFv3knsmVglK0JKdFNL48Ni+Tp0JFLL1miNntQu5wEwIHmow8zUVdUkniOtEei
	 t+p9onvDV/6xx7+5ZuhFfTesT/ohy3DhQ0OHP1KwUeR6wiyCCvFSl1hjwVb5+Y7/myIZ3
	 tNSQXPe3XpHc+S+XETaHhc5Oblyq1ayzh2CQNCF5MiIAl9qw/smbH2EEdQbMeVxXUfI/K
	 eph/BH96W2Lzzdf5twIjvV1Fo72EznU+9Fh/sFECzyMV4XGE6i/XZEmPukdu8meTJPBeF
	 AG1fM+myoKDI8Z2SRKs952KLIaLvMHppzB2HgubAnZ+f30l/F/hq+6GaU3dV6gWKmtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=VmJSg6JZ;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF22606A333;
	Tue, 22 Dec 2026 19:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF22606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=VmJSg6JZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797969282; x=1798228482;
	bh=8x6UTThseOUv0iaB8FhyzIpSbsOdteGYFNWmROO9EVc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VmJSg6JZFF0lAMiMYCrfv4ZH+FTlV63tSPCGNaXAb5gZyT0juqt8hnpkQMUpac5KB
	 YGRZifeOGoQ3cmzIX52UKT3H+sNIT8KgqWrQFwdax6FJMV/lgD/GhFj0oo4D8UDVxn
	 SJv7UNm4k2njJVX0rl5uRmYX8x3ynyJ2fZFnczI5ZikrXak1SFl3cjrGJz8GCCzt1J
	 unYsH0Bj1Nct6FPr27LdPb8DUisu1WmFB2DTKkf+y5+4ri2/eJTEfkmcsPL16yFftI
	 r1+DJ5TpFc+JNN30ZS2kGu7JBb9mW7HxPlcvp9FHwI4zvAQeAvSywvtfO15yHOZXAj
	 930cYDkh+IY+A==
Date: Tue, 22 Dec 2026 19:54:36 +0000
To: "H. Peter Anvin" <hpa@zytor.com>
From: Zaid Al Shareef <zillowez@proton.me>
Cc: Ard Biesheuvel <ardb@kernel.org>, x86@kernel.org, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/2] x86/efi: Fix mixed mode boot with RAM above 4 GiB
Message-ID: <59804LfFMmLZFrmIKwle1NzfnDY3I5Hi7sRZIxXRPUVVnNuWdynm6EpFjXPF-7lZi2Csrz_6Bbt08k2KacFYP4O2XA79F-ZsL4dBy3qdwek=@proton.me>
In-Reply-To: <95e58246-a940-458b-9363-e1e099e99b0e@zytor.com>
References: <20261222-x86-efi-mixed-fixes-v1-0-80ec5efaa978@proton.me> <5e819918-bc00-4dff-add8-893a231257f4@app.fastmail.com> <95e58246-a940-458b-9363-e1e099e99b0e@zytor.com>
Feedback-ID: 82360170:user:proton
X-Pm-Message-ID: d5fa63854c58c7e057083d5b60b765e82ee7a48f
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 2026-12-22, H. Peter Anvin wrote:
> It would kind of make sense to simply filter out memory ranges > 4 GiB on
> UEFI32. That's pretty minimal, and odds are than UEFI32 got it wrong in t=
he
> first place is pretty high.

Yeah, that's better than what I did. Patch 1 can go away then, and KASLR
just needs the same limit since it runs before the e820 map is used.

Ard, would you take a v2 like that? I'd test it in QEMU first.

Zaid
