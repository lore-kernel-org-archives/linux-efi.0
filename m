Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968270;
	b=o/GfKB3v99FjwuaiuNtJ3sdsaBP+/cpFBYpsUWkIdPM93mDOgp+3d/gB4A3W0TPL/TX0
	 eooxHBwB+e7NmoXLQ+6q1bBtCRc1u17QS00YWS3jp8R4n/RMFogZcTSoZgwdT2z2URdJq
	 vo9HuCK9rjPTs3MnKe3ZIHo0mMVjLLlVFUPAYk9cfpg4FRG+psyjfBHrdti2Fw/qzQnrG
	 QqFZQDJsshTDWdK595YdZYDmf80Z/1vZI4igwBnEeXgfjJuDKMv3JDoWBwLUVFA63QYdU
	 Gdir264iLyyc+ZM974d0ClpRWA5tSBNQfD2jkfj7hDtwcv8IpdfeE0Co3dLnOwvy9bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968270;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=514nlrAt+yfClvz2TFffMO8j7ERXDB+TEYLrjWZ4pNM=;
	b=gwlv/tns0LyIcWkcOUXiuOKV66BWm1CS1mUhit2nJc+91M7dTitcGbROlckwV+xKiavw
	 HcLcuO5zUa98zKzRvVChLAFD4wqdJ9GbGHaJRf/2ZaGnHPcliIHnWd0/clEwLwd8bJQ4N
	 8GIaDO584TTiNQayqOnGMx0V9dLmgs+zy2T3EKVBwyZOxdE5VFjz+qlQh2TUwR5iX7KK5
	 Dy+KYBjvCRRULFjq/i1avpb0sWUL7osrGoSkK/iihzkHIDduNnTiVaiSvOwvsUX3A8yJj
	 Orp1CQihSIYwA9enelEBX5lFZMfyFkhT4yTs2h39IvZYH1mL8ExJDxV2xj8X6Hhhxtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zytor.com;
	spf=pass smtp.mailfrom=zytor.com;
	dkim=pass header.d=zytor.com header.i=@zytor.com header.a=rsa-sha256 header.s=2026112801 header.b=Ig1bwJvp;
	arc=none smtp.remote-ip=198.137.202.136
Received: from mail.zytor.com (terminus.zytor.com [198.137.202.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC05606A31A;
	Tue, 22 Dec 2026 19:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zytor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zytor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zytor.com header.i=@zytor.com header.a=rsa-sha256 header.s=2026112801 header.b=Ig1bwJvp
Received: from [172.27.3.124] ([76.133.66.138])
	(authenticated bits=0)
	by mail.zytor.com (8.18.1/8.17.1) with ESMTPSA id 6BMJbAJF605305
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NO);
	Tue, 22 Dec 2026 11:37:11 -0800
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.zytor.com 6BMJbAJF605305
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zytor.com;
	s=2026112801; t=1797968231;
	bh=514nlrAt+yfClvz2TFffMO8j7ERXDB+TEYLrjWZ4pNM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ig1bwJvpBgI9tdx8a9STmEjYFcRivPFC3BnL0xIj+sDEIsnlP6GJwCMb2l7I33APs
	 OYlj0PkmqM61unchPalxn+Re1vudOb3xIP/B7aUFYdT91oL0sx5Uf7bMDxS9K2zxLt
	 kTJTZbB42Fda5+BkOG6Z30LPN5TtGmKTbOlS0k+LgsCsasdng5z9/UQtYuSywei105
	 HYpovSysg8w/wfXW8kc09I+bZ0yG4ScTrHEhlmpi8BdutuDYCnIB30Thtzgg/N6aWS
	 ko4zDaienDAjnGQCCa5996v77GLHggXHsIz/D17wmHQ1WzG49WInNkLEQ73piUW8K8
	 Ao2Pb/xcROkSg==
Message-ID: <95e58246-a940-458b-9363-e1e099e99b0e@zytor.com>
Date: Tue, 22 Dec 2026 11:37:05 -0800
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] x86/efi: Fix mixed mode boot with RAM above 4 GiB
To: Ard Biesheuvel <ardb@kernel.org>, zillowez@proton.me, x86@kernel.org
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
        Borislav Petkov <bp@alien8.de>,
        Dave Hansen <dave.hansen@linux.intel.com>, linux-efi@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261222-x86-efi-mixed-fixes-v1-0-80ec5efaa978@proton.me>
 <5e819918-bc00-4dff-add8-893a231257f4@app.fastmail.com>
Content-Language: en-US, sv-SE
From: "H. Peter Anvin" <hpa@zytor.com>
In-Reply-To: <5e819918-bc00-4dff-add8-893a231257f4@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026-12-22 08:03, Ard Biesheuvel wrote:
> 
> Thanks for the patches.
> 
> However, this issue only exists in artificial scenarios on virtual machines,
> where you would arguably prefer 64 bit firmware anyway. Real, crippled 64-bit
> machines shipping with 32-bit Windows would never have enough memory to hit
> this.
> 
> So I don't think we should merge this.
>

It would kind of make sense to simply filter out memory ranges > 4 GiB on
UEFI32. That's pretty minimal, and odds are than UEFI32 got it wrong in the
first place is pretty high.

	-hpa

