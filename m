Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460832;
	b=Z8+mVBZZHOsPrgvsq9VrWTX/Mzj0SfXE1TNUwB8NjIWZKgX6uk6Tli1Fd2hz8mD9sEs+
	 yIDGAohxWo3TwtCP9a8/qZ9n0CQAdLUf5a/8CcMTnLsnoRwKFAkHJX600ituFzzY74fbl
	 W8G0miOOeUn8M6Bdt+Z28UQqIPKke5JVr4tFiOqyiuuKAXFCouI7M9Behb8IOrP72/zzz
	 mB4sluf84pbDf/dfD5rlrzBPyhBMvXgPEjEND8TgHgZEDyLQVZ8zQTHCUhmUAmbEOfRHk
	 z09+m0uv/wJzz3gd7SEJKaKqHNnMPMoJwteyTg2wYR7O517/eUQ3+L+ij63evee9Zxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460832;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=FwSSphLhdvgw47TUhnBoQS8ALxgHLN1c2PUrHGOibzQ=;
	b=Qf0fJe0opnt/hPHBPJQfU6nS4uc5mCM0vu1TeSDwwun+swlSSTDbRZ7HG83sowmMX+yh
	 ID9SepM+2pm8SYNGEEgXkwZrkXRUd/H7ur3a+9mm8549jpT5Xceehbn4J3gdunRkt9BqX
	 5PUBAlFKZCLObs4u/J48YY1/3SbIiKsAZuM6xZ6YzcyRI7MQy0J8eoRZfuODQE3OJtmFs
	 ILG+awk3pBbHwQBWjLVOrW/8t3fsOsNEeT2pHhtG40Owi3NLS2SeDhHjIZiJcTS5cUw2i
	 jrgfpvoCmmeWY6+KK3MQZm683QIqhkUMbiEwaU0Vq024I8RIakRvcNT9Im44oG5/U2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LY+U3zUM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D246606A322;
	Sat,  5 Dec 2026 08:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LY+U3zUM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897221F0092B;
	Sat,  5 Dec 2026 08:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796460832;
	bh=FwSSphLhdvgw47TUhnBoQS8ALxgHLN1c2PUrHGOibzQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=LY+U3zUMiuWodOcfQig4gudP3BMHoWmZjVYe+AmjwM0G36QPrDCY8ImmaA/EQLTpN
	 hXAxCncm2li0UDDmxBgj7f65oVM6YrNJNe3eH4ajbhFTsdAXo3uhCs22QP4ex3tVUE
	 7CsA9drQq7Hjd/Kb5lC7A1p2jC+7btJCvPw4Q+Y4gleiYQ3NB6JMnXVs9JCHyP1S05
	 T3+atC1QYwXFHzQE4tmLXqeTrqvCG91G6xeM1JzCiMuLsx4UJVc0+0H5C//Zoz8SZo
	 4DJrBFNKcp0ha584R0tzBY8+PE4vFgzJJpvbPUSwQrATYikdHTupjAZXPFmlni3xKC
	 S5ertLUosbGKg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id C14A6198003A;
	Sat,  5 Dec 2026 03:53:49 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Sat, 05 Dec 2026 03:53:49 -0500
X-ME-Sender: <xms:G9ETazLzmwB2Vw7wLd1tTq7_AuoftVQ-gHBNglhLfjLd866hnGDMZw>
    <xme:G9ETax9MjMh4JnFhCb54Ub4tOY6zHR_RISnTv_1H9XKc9fioUs__aNu1RFqE_q1tY
    qhpnjSkuRC0c1rGTJpYNQ3dOpoTlvxCazDp2zlja4uPampAqOHKaRPp>
X-ME-Proxy-Cause: dmFkZTEdXA1SvonwkgpX/BtmJGdHeVyr5KpwStem2JYiIqWlrqcv3k8GrOaCzOBMpR4ilr
    ICcQKhLafLxIhSoQbB8IkFzjpZ2kfTUcZ+MX3reAjcTW2MZSxXfGrRRwNMi2CckPbYdaAy
    lOeZFp0Bq52Xsd0PdJ6FQbkLIgil6ZfqHOD6PmsD3dMHGXcRPFFIcPs2oPG+U9VO0onbh3
    kwkLgA/pWdRLCo/2Phg7f/ibYsqA7SjnMTA+cjdTcP4edL7E/U6RndeMuOmFhgdopNM/hb
    vQdyoqsCM+GQlr6bXpJKYfeBV4w7BAV8b7d4M7laGmu0e1jylbdFvLzTsnVfZMcJ1Oh9if
    QfgqXBwAKXiwrWSxaZny/yQtN3EuaVgW5199LD1rewDXFIQb22c4kGyAMe+EvOLHm8F53a
    75EjH4uxxmQBFqRHqyDN1NGEDQmOHdPcB6RunfgaQFs09Au56j4cHgX+7VE+M/1GnCgoNV
    fA4clpJao6P8fsIvgrXMv9xZJq9R39FQqaNjpPS3QOXhUqbWkwXHkJIntVMXVknxjqUVjh
    HyNMdl9gdO3bFLQNzIftOYFMUc7oUMRfu2bugjPTn9L+g2pW73R2/yX6AlRW3EmjxKoBtz
    o7DEboWohhIY3neOa1tvOt+S5GDSdL67ESVbMpmkX7PNFNFUlUAjZDvHsB9w
X-ME-Proxy: <xmx:HdETayL6FkJ7RWp4J0Jd5UImf7wNRFrvxDWC7eQcW2uNGmOL9BXaZA>
    <xmx:HdETa1ErC2vyLLiDj0hCnXxyroX3BRzNxO3uMUMotsQGiWJG166PKA>
    <xmx:HdETaxuuYNc4AZzxBS2Djujit-3KYhVOuYXJ7Tjxu3xt-zVnPG2f9Q>
    <xmx:HdETa8tnSHqNUIU4qSOWizPZweTI6dlT2M5A3VuE2bap0Rq4slaBmw>
    <xmx:HdETa3BvfMLloitttf2MKxUa_Y4GVCi9jV60miZzjYfoT5S405OUeDES>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CC26BF80093; Sat,  5 Dec 2026 03:53:47 -0500 (EST)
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
Date: Sat, 05 Dec 2026 09:53:27 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: sashiko-reviews@lists.linux.dev, "Ard Biesheuvel" <ardb+git@google.com>,
 linux-efi@vger.kernel.org
Cc: "Borislav Petkov" <bp@alien8.de>,
 "Tom Lendacky" <thomas.lendacky@amd.com>,
 "Ashish Kalra" <Ashish.Kalra@amd.com>
Message-Id: <c5f7c4c1-517f-4348-8219-82185fa78b8c@app.fastmail.com>
In-Reply-To: <sashiko-outbox-250271@kernel.org>
References: <20261204154842.414894-5-ardb+git@google.com>
 <20261204154842.414894-8-ardb+git@google.com>
 <sashiko-outbox-250271@kernel.org>
Subject: Re: [PATCH v2 3/3] x86/efistub: Don't bother enabling SEV in the EFI stub
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, 4 Dec 2026, at 18:11, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] x86/efistub: zero sme_me_mask breaks CR3 masking in
>   efi_5level_switch()
> --
>
> commit 6ed7d1eff8de535daf26e44568a238a0ae556e41
> Author: Ard Biesheuvel <ardb@kernel.org>
>
> x86/efistub: Don't bother enabling SEV in the EFI stub
>
> This patch removes the sev_enable() call from efi_stub_entry() and its
> declarations in asm/sev.h, relying on the core kernel's sme_enable() to
> initialize SEV instead.
>
>> diff --git a/drivers/firmware/efi/libstub/x86-stub.c b/drivers/firmware/efi/libstub/x86-stub.c
>> index ebed96c03fa71..3ccc4670b2e12 100644
>> --- a/drivers/firmware/efi/libstub/x86-stub.c
>> +++ b/drivers/firmware/efi/libstub/x86-stub.c
>> @@ -1047,12 +1047,6 @@ void __noreturn efi_stub_entry(efi_handle_t handle,
>>  		goto fail;
>>  	}
>>  
>> -	/*
>> -	 * Call the SEV init code while still running with the firmware's
>> -	 * GDT/IDT, so #VC exceptions will be handled by EFI.
>> -	 */
>> -	sev_enable(boot_params);
>> -
>>  	efi_5level_switch();
>
> [Severity: High]
> Does removing sev_enable() break CR3 masking in efi_5level_switch() on
> AMD SEV guests?
>
> efi_5level_switch() calls native_read_cr3_pa(), which relies on
> CR3_ADDR_MASK (__sme_clr(PHYSICAL_PAGE_MASK)) to strip the C-bit from
> CR3.  Without sev_enable(), sme_me_mask stays 0 and physical_mask keeps
> all 52 bits set since initialize_identity_maps() never runs in the stub.
>
> When booting an SEV guest from 5-level UEFI firmware with no5lvl,
> efi_5level_switch() will dereference cr3[0] with the C-bit still set,
> causing a fatal page fault during boot.
>

This is already broken without this patch, so I'll propose a separate fix
for it.
