Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956258;
	b=NYBSzGrCoJV9F8f0x1GyM98uAGu7lnS/BYzFF8esPswpBfVr1YoaOWLL1LtMum5KpaaT
	 9tyUUhnEeJsWZE4oHRDWgf4idWhw6ggARrOLSV6JvA1RIcFQAPX/KdLYLsuv9hGgHj9lA
	 cb+SrYu4gA5ER/o/BFFeWEko2A6E4lM4tFRpisrx132DkOGcVJtQvGZuCVGHrXgaVcVcn
	 XjUEhgAJ3XRvraX+m271sjXz+ruGPt152CuLMr9/XoYldNKgg0wcopBxdui+ERmHoaXf1
	 kfgE5YBewC3bp/MAftsk1sJFEPgEdDvS1Fx5e4dj4DqwAgR8l+4RkrnS770couHyo3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956258;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ciYv9hcpVbrcHLsa334QqpT0WWDIEZvQ9xNqImOMT/k=;
	b=HdVbmomtF+DNqr7gpU4ms/bqk8mvkvXu+OF8wL6QTh9Fff9tGUD3nx5kxulIPotqbdQd
	 1kA+MWNgE2KKYJi4tpnX1iWPN+rVoV6IKx4Ck0xd4uPXZ8y9chK3x92uy+boJYWyYH8Fl
	 Gc0MDh0DsbmhtXtB3xN6bG/HAb+5zQ9e8170kyxcohcZp21DLotMdXmnRBzxcLOFtVDZ/
	 GyCrXnJOlzbUgED+9bpC0S+Dgv6dK2iRHaKo9o8zalcfLoLgfwSmHv5Iso81mYvv1mvDG
	 nFcbLMSeUrjq4pfBsqybgL7spoC0iJHBqvSnHNJnQ6QoiB9ZWcZZpTtHZkL8m9O7shg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mrgW8TDH;
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E365606A333
	for <linux-efi@vger.kernel.org>; Tue, 22 Dec 2026 16:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E365606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mrgW8TDH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797956245; x=1798215445;
	bh=ciYv9hcpVbrcHLsa334QqpT0WWDIEZvQ9xNqImOMT/k=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=mrgW8TDHpXBWXPOXmaC3sl7wKgFLl5uocl6oW4nfcHOhGcgwfNXba0zxNe7FDATJh
	 dpngddLtmepmTbF/LHlH6un90UUwX9l5u2Z2guD866atC6aPioxdhLFzKQCC6cLBq0
	 SnLoGd+FMNcYbVNvNtnYE6NOq20I5QokHt+WOx785+WVC2mGFwUIVk0JwKXQirspKg
	 dE/c+qL+51rvTp+IY1wFwpx2AylA/JtMUj0xq50ImNRgjoaklivm2LahCGS2X+jBQQ
	 QRg2PSYFmB8nHk/zpY98PIBL34M9alp/a83niw7fi3Oo2EjOaIASAERu5ti9kIlou2
	 ZCsZxvouXylNw==
Date: Tue, 22 Dec 2026 16:17:20 +0000
To: Ard Biesheuvel <ardb@kernel.org>
From: Zaid Al Shareef <zillowez@proton.me>
Cc: x86@kernel.org, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/2] x86/efi: Fix mixed mode boot with RAM above 4 GiB
Message-ID: <RCJkZBjss1AfoAcntOFwkgdeFbZmgNoDLHGa9cDoWWwCO3JWmrHd6n0iMcBfxQ9zEg1yKuh2oUassAyyS8TNiOMAvCy-53ygieTM0UTDb-Q=@proton.me>
In-Reply-To: <5e819918-bc00-4dff-add8-893a231257f4@app.fastmail.com>
References: <20261222-x86-efi-mixed-fixes-v1-0-80ec5efaa978@proton.me> <5e819918-bc00-4dff-add8-893a231257f4@app.fastmail.com>
Feedback-ID: 82360170:user:proton
X-Pm-Message-ID: a5211c8aa90ab41f66ff42a4571261bbf31ccab2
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

On Tue, 22 Dec 2026, at 19:04, Ard Biesheuvel wrote:
> However, this issue only exists in artificial scenarios on virtual
> machines, where you would arguably prefer 64 bit firmware anyway. Real,
> crippled 64-bit machines shipping with 32-bit Windows would never have
> enough memory to hit this.
>
> So I don't think we should merge this.

Understood. I only hit it in QEMU and have no real machine that shows
it. The fix looked harmless to me on machines that aren't affected, so
if you would still take it as hardening I'm happy to rework it;
otherwise please consider the series dropped.

Thanks for the quick look.

Zaid
