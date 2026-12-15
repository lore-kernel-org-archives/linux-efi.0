Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329557;
	b=ylmhBRaJ5ByxO3lvc04uBYMpYgznBTmRMQSiJRdbYdO6mA1Z3ezmdgOXILw4vzaPGALF
	 pnJ2q1Dh4ymJ+FpeuH8UCHtU+R82s31blXk89xN69reuJwvtg2hk+2nmzKvcH1G8rdY5u
	 1wZwLZj8QNbIzH4j/m8bBRUhV1OSyYlMtyheAyBWK9o16uTy2kkU5lw26i8pxqbvNcie4
	 4kZPj8zGlkouFbpAvSf+TS75ZaAf53t5kXB55IzzuyCHlRgiA5oEIo94uo0i9FhAzAg+v
	 4oJMlSF9vibwbPzgGzC3bJnt/ycUuHy1XSLBnU1issnFocR4yjCYjB8iNB1PPY7tfKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329557;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IEOLc5gfbwVpwTIAieNpk6EIT8wHxBot0ZF+iHV/Pn0=;
	b=qoYwDPG2d3t05DWNqHXMSsaNZuVUSA40lTMz5b5MKB33qOYIKBPoDmUIZuGdP1XiIaco
	 9c3Hk9Ylng7QDotCtGTRpeKOI7HBxz3R/aSjlvl7bQzCDGZk68RYFmk5RRRwiXx374/hS
	 E7Nii2SlPBpd6EEnGWytI9WCWyIFYwe4tcd4DJTzS7KaYcPXJ+qYAxfJ5UVxfsJQhw1I8
	 wKr4BMciD9rknRZTFYXm6JUXpwJLALnwaXrI/vVr776MecDuCuU7OqY44wJmb8vwiCYVP
	 JhRPBMzQSUXBuzYHvgHqARkWcvNNsWJ4mQ8iqjxKokUHFoBaYyIGR/e2QYYibTMwZvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rcleoi66;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF457606A31D
	for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 10:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rcleoi66
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722611F00936;
	Tue, 15 Dec 2026 10:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329556;
	bh=IEOLc5gfbwVpwTIAieNpk6EIT8wHxBot0ZF+iHV/Pn0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rcleoi66TWgMVLHwlH512O8pMUr97N+0rlZCQkxBbsiOYWlWSbJvmPvzP9se9USIh
	 WDek8kH3bgj2g0+hNzmG/s3qrS2lgvt3in2sZDjK4iiRj/1UKMbI5G5ZMeiRpDeJZs
	 eLcZARViUqmV+3TmgWojpoj912GFqqBj3jO8rgOlNLZvCG3F0PbAHUkIi0AdQteFYi
	 AceP6xxAuhY6E4/kCJYDT4tUlKQHmmt+epk67fLFnS07Q0oDJnchaeu9gtWs7H+fFd
	 bQTkKpWndcPE9Y5eH3J6PcWQMxt7ceA9ODfw3PPsvPGgtXWec9zxC0hdoehMIz0EL9
	 WfBLaAHBrXLrw==
Message-ID: <sashiko-outbox-270365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] efi: efivars: Use uninterruptible down() in
 efivars_unregister()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harshal Dev" <harshal.dev@oss.qualcomm.com>, "Ard Biesheuvel" <ardb@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "Matt Fleming" <matt@codeblueprint.co.uk>, "Sylvain
 Chouleur" <sylvain.chouleur@intel.com>
Cc: linux-efi@vger.kernel.org, "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Amirreza
 Zarrabi" <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com>
References: <20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 10:12:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] efi: efivars_unregister() tests void return value of down() in
  if condition
--

commit 315829066ce6299f8068eec5b0cc6ae249364bb8
Author: Harshal Dev <harshal.dev@oss.qualcomm.com>

efi: efivars: Use uninterruptible down() in efivars_unregister()

This commit replaces down_interruptible() with down() in efivars_unregister=
()
so that driver removal waits uninterruptibly for efivars_lock.

> diff --git a/drivers/firmware/efi/vars.c b/drivers/firmware/efi/vars.c
> index f9c28fbdb26df..5771a09b060e4 100644
> --- a/drivers/firmware/efi/vars.c
> +++ b/drivers/firmware/efi/vars.c
> @@ -105,7 +105,7 @@ int efivars_unregister(struct efivars *efivars)
>  {
>  	int rv;
> =20
> -	if (down_interruptible(&efivars_lock))
> +	if (down(&efivars_lock))
>  		return -EINTR;

[Severity: High]
Does this compile?  down() returns void, so testing it in an if condition
breaks the build, and the return -EINTR branch is no longer reachable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-efi-null-a=
nd-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com?part=3D1
