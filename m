Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500061;
	b=IAXdysjtjTdP4keAVBKj4FPu1udOpU9b7coRagfNb1fHjYjt7wKDM6Np2ftk+7uiVcn9
	 hpgup74iMr9rcLjDg85IZfappJ/GtYdJ4EeG/ga23fdDeSvjab1IRH7MDallPzo7ZZ3/9
	 GelyWyIOMIVvh+GTxTRQe36Wi3XDluSupdRHbRfP05RCgO+SDsRCscFx5m+rJnC7uABdz
	 ti65Za44uqnDT3EY+uDUQkMEf0r5xATb80SGTveVhm7krKE3fHqqotVVhlq96YHotntQ+
	 Q8pT/IkrHgkfj+m6A+npwh6HioFz1AUwdH380JM4Ye4Ffm45kRJ6ifvKlEWdKPgn/Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500061;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=b14CnX4w/AMXmBkgWsiEXu1E0w7cEyBqd1RPOAVxIn8=;
	b=e1XEZ71AzyZdk+nhfuqDyR5xZsda/+z/dgjafkr3VQz6BxbCEyUvc8Rp6bMZ7Q7/XOqW
	 Fv2aNeoTqH+feQmAuuOE7KV8er/ZecZEY4WUic1UiLTQwVo47Zt0tVUDG/7pFWr8056DQ
	 oHhIer2GjgtvVBaYXKdlG4jsC1kvaGJI8jtkk6xXK8jpdMH8hXS19Li5zhyYyhmu0ibqd
	 UMsB9YDiC9lozDwMjPiNNKjlK+s2zDjWkarQrwk3lpQz8A1KzcBh4I+IuyuDJMfcMVbVc
	 jOmkegQGHKtEI9MaD1O4tsuUX4ej7PFDv2+PVYtIFtkpw8yIU5bMO/VDZZ7SHbmAlGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=CEhAu9QX;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A690D606A330
	for <linux-efi@vger.kernel.org>; Sat,  5 Dec 2026 19:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A690D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=CEhAu9QX
DKIM2-Signature:  i=1; m=1; t=1796500058;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWVmaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:UdDjh9P+cJspdjJvhFiJqlMGrXpv
   6iwiOoKQYi1xeYhUzG03Y1ZgiE3zSxg4xbKNYVqA15ETY6CpmR4JmEoT0xhNbs9uOR32+2ER5eP
   hyMrOPbUH6Q7BLvk47c1h1WCLdjvgEUgrnV+GZnNiPeg5YMqkkfbQTgaDVbO+HniBsq1Mpe8DRx
   NKxfr+f8ceMnbh+6Y5Gv7TFahUilq9or9asn5oh8QvcKqZVkFu2UmSCrtt9nMT6zbzmhXH7DAZx
   9dvSSq3Lft/raGOcc4hNdNuy5F880RtFPofRAfswurAPdJHcW8Kx8DbZ3l1G8/DGOvE13QPj9oV
   GU/XyctR//iuVg==;
Message-Instance:  m=1;
 h=sha256:
   f6qo+vgiMGKbvgjSgYYEV/ZCkifixM2SQUSFiAK3s2U=:
   jxQY2r+Cwk5EjjuZaM7u1h1zR6p2VxSoy2XNQa/Pm3U=,
  sha512:
   KCpkFElNBTgJKdMP9+2iAVE0REb8BuB8WVQjh76ZZ4vblHFYo0kh4Lf2imcq63r2YWDQTm/lfA2s7/vgbpZxlg==:
   UA6hWwBKKQsMYc2smdRmENx3Ztkr0zatFTfzeQdIGJe7wH1vXtOItAYlOwkGmtcRt7e2N37hv3zBkgB2hWz5gQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796500049; x=1797104849; i=markus.elfring@web.de;
	bh=b14CnX4w/AMXmBkgWsiEXu1E0w7cEyBqd1RPOAVxIn8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=CEhAu9QXr2Tf+yj/bp+okeVJS0JnGWSj/RGAIJNdSG9Z7gVh1krJrBpKLvPPSzxX
	 /A6Xy5zJp6fmWPSdYSzjc0YuMeZh6hd+XD01ey32BSn+omMMJTWwIdNsJzv3d9b8F
	 8808OVLVyoxw1OLo+V6iGDuRBtCmBRXpTwbJMc/31Xm44zoIypA7xfs+sEsq1cb+x
	 Miz/Ok7IqBz0c1miRpqYvIEr2O+BUFMHolVueM7FH45ZI0vNH8jQXKD5KkPxpp7Fa
	 od7oWMRiVTkbZwHvtTmM3YIthfQR2Jsk50/J6cxApmjwxfd9QCI5OLe3o1vq43nlu
	 8V2h3klAP1yfJ6EVvg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1N2jWK-1yaelx0SlQ-00z14j; Sat, 05
 Dec 2026 20:47:29 +0100
Message-ID: <5885e12b-1e8f-4c3b-a373-f016aafef0d4@web.de>
Date: Sat, 5 Dec 2026 20:47:24 +0100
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
To: =?UTF-8?Q?Jo=C3=A3o_Guilherme_da_Silva_Freitas_Lima?=
 <joaoanandalima@gmail.com>, linux-mm@kvack.org
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>,
 Kees Cook <keescook@chromium.org>
References: <20261024104552.394-1-joaoanandalima@gmail.com>
Subject: Re: [PATCH] mm: ppm: add Page-Plugger Under Memory to Page Fault and
 Overcommit elimination
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261024104552.394-1-joaoanandalima@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:xMb9jAH8cqjtHxzTq55TZ3OdleBVGxUefJPy8AcGxUm4iSsKRIs
 REfoyNCrAgJnWLvOyyB65CuWkk47LeWqM/G4SmrM/vv9T4E1WqXJwfXUyeNzl0dEwqHcn5o
 GHZt5MN4vMErDjbGO4uSoJKjDF0PJGLg9FxZuQEYrt4Ua8Ij+UKp7vQGZDSNhCzFzEJ11pD
 ra3GB1vQnGSbtrV7TLo3Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:OaJE0jd0qio=;YxgIhyolq3NKRqs9U2US/5Tr+kD
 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
 IW8=

=E2=80=A6
> I additionate a Buffer/Cache with store important objects.

Please refine such a change description.
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n94


=E2=80=A6
> ---
>  include/linux/ppm/gfp_types.h |  74 ++++++++++++++++
>  include/linux/slab.h          |  11 +++
>  mm/memory.c                   | 158 ++++++++++++++++++++++++++++++++++
=E2=80=A6

Please reconsider the placement of tags once more.

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n399
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n786

Regards,
Markus
