Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274597;
	b=As7txbdmoKTCLfUM9A4a0n+ds7GKvcBm8RO+elQUo1WcxhKvZNbz1biFY3Um74RokDCT
	 49YAUsrqJGCFOTNqquK8xZDy/hDkJ3LCMPSCmQXZJcB9Bhb9it1gw/K6zIsP8movjnjSF
	 JOsMCBr0dVnB2hlroCYk4WL7C0Cg3vPsuQsZRufVRKrhgV+1oO9nqlUfRTspiSluc/858
	 qt4NvpddWH0oM5+lZto7pc18R90+kI+cBYewEnFluAOhqIi+BIENQryAUoQBY7DPdonPJ
	 +cD56+z1c2tjgaUw2Ao50hx5qF9eUIYa5pEVyIQHF0Xp02d8RtU+K8vNAwWyYqG/0UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZzZuAR2lfJL+B6v9EC4oZtbxMIe8MW+Jg6kT5Nw/waw=;
	b=f+RZ/PBldQ1Umob3oBjCfDs6BjoEmQSP6K3QS8Uh3tuxlk0P7llpaVRlErP/IVZm84fD
	 kxyG6J0sX2n0bPovigEVBg6iftgVKRWfIudqLOnv+i071soPBjBS0h7vRGTwUULfnnJ3z
	 QZ1HgE0A3ZvbguYCYx0mhvzAlQe1n5b2En9t50AIgqr7YlQ7VnHJMOPZOMwW4MClL/x4c
	 s/7liv8NH2XtlwIo2OYEH3lWvTpChH5vCDax/JGHPD5P4yOA4eRv8/d2uXz4WJ2NolphY
	 JqhqRRDRoWFMMlG0TgThyaQW07rLp940Q6mVmjavAnutXounzv83QKRwKPWesHed9jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDJT2iEB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4217606A31D
	for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 18:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4217606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDJT2iEB
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a9b26481so320870e87.1
        for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 10:56:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274595; cv=none;
        d=google.com; s=arc-20260327;
        b=hU+emh0UpE2xYEvX2TKh/RADz+ON7Y6m79HT0yJ8908E1cdPlTf0JA2YREC1c9gOLy
         19ps3luTFTSO9gFBGM17UjuPzWsoOj/CXgqDyWG7GgE08FBYT6YDO1mv3FosuCvTQlSZ
         aAA5NTcViODuoJdQLY2lcWHyNVq2/JXLRN9g8ut7ZqqZbKpWPg85qq+G0YvRCepM+5cf
         9gv/mFAH1Heu45ovFggt+vpkQCNEX5kg7hlPWbIas6VZDjDqjy/diqVxQvzG7D24FTQU
         0xd+38KmWbHsW3VHV6NlNDG7vcIHkNIR9c80tfwpH2E36KbWLZ/DAvLsepG+CAOdnn7V
         BfpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZzZuAR2lfJL+B6v9EC4oZtbxMIe8MW+Jg6kT5Nw/waw=;
        fh=xPSH4KK6tSdxrVKa51h2c6deknhoMBxNbHij9tg5xR8=;
        b=ADeofYlpmC9nPJj3AC59MM9a/kacUZeCR18t0374rUsFDHNejjtxNbUtk9ixedQ9zt
         /NXyDET6ELVsQxvePp/RxSrgnay36lwhbMo3aAoKAuyDS/d5nsojWZcjJ4vwonkmnN9K
         f7yV3xs1hKWMl4+PZ9c1Wta6cugSPVQCMNNLUiYCNVumh8dflII7VQ9niU5PcvCJpWDa
         XWkV5rwtS7S7bKkdbMITOJJm5IQRwgFqgqJVh41XrgG/Cvq/1huZv4iUoBP2xIispGxW
         16+ooi7RAxPlVLvUSlNn+2tizTe8rPSBbeCQvTiy96RhBpd9Ehyv9mkkg5S3O1F8UgZf
         wfAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274595; x=1797879395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZzZuAR2lfJL+B6v9EC4oZtbxMIe8MW+Jg6kT5Nw/waw=;
        b=YDJT2iEBXoQuH/PXyRnV5lUCGQ/lK/xSo7lUSCE2Rww0ghdXbk4yBarzBKNgIM2vFD
         n/ansy4+n881axCIgIE+wcbH2BFb9VlyPlnv1UfTOx9HhtXrhWhhgGC9BDL0WIb3KtN8
         nxFAVW8Ax9CFfwAG9eyLcisBSwGtnVUhoK9LhDY2O/6nigUiRCskz+INQ4RiY4aPThPK
         1whXIiqcYTiWDvBXWcrtmAs1TJfm6EPS7E7/LRJnUmaSRnMby/EW/BN9M/W01l4LCZ4e
         rAw+pm3jDroo/s5SzFmCr5RoxwQeoQSza5NHUpTMcwE+Q/DH5voMt9Bh1XJu6bCYoxYb
         FLcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274595; x=1797879395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZzZuAR2lfJL+B6v9EC4oZtbxMIe8MW+Jg6kT5Nw/waw=;
        b=oSG02v5giITsrMre6P/XOfeUCxg9z7RD8Esg48kFb8cX3WhAYCQiXgp8HnXP71p0jg
         DnLCCrpU9NSyJHHPMw4guIZrU8VUX/Q9ZR/tUNPuMS2hv4kn7clQ8oEfXWMNulduFtYz
         7hQb527QvLCoLpEVXtah66jKY6bhuqco0LxolgtC+h6BcDP1AHpmu+QMu+TW6Nh4KtY6
         sMJyXgHBNKCbDXFqVeQ9GWK5sTIVwYiNzwo2saccBpfR6xC1RylJdiu79g24QFbTEkG4
         f4iUidCGPLR3jLWdHVVdHQY2Qiyy6akZWeu2UABF3p7iuCx3i32Kt3efQ0kP+VRx1SPM
         gAMw==
X-Forwarded-Encrypted: i=1; AL+hErEDffGJF1zHp2Y/jYXNJ/0A84GzY99RFgjDQfM6FVuWISaDdg/GXxi/ZjWNNQBolNvixe6OiBa77BY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs3gu3i6O7I72nJaneDLnituOpJzrUWjH0ZtKyPABv0k58/Iw4
	0ET9i2jaMealkCikU7/gC08pwb1K78BKdGvpyq8wGmY1jZB8sjMABehajodD5owbi2Dfzx/mGy/
	xGDOxYBs/dgmgjd6tjXvv1ombkIQ39uU=
X-Gm-Gg: AZFdTZfA1JQa/CXU6plrtYPPjFjZ6K+MREvdTrDi6dVsK9iyPclUamb0p7Dton/60yP
	pEYNHHjRZoJJxASlRp0r+LBv0SYDN/lmbeZbAZT3IaonAfdCzoRUrW90NrKHX8blf2yfbfdv4lB
	xCYfPo0HW+iUKJcNmEKQ1CSrkbBYvWyXiMAEOCGKotsprgkVQm1bgcHgzBEnsCDhM01OWu1OEZl
	Q/KmP8scITEsjHahwVsup98awpiSEXNsNz/RzFS9EZTve+/K97WjoHCnjJ1GJlGwYNDIt+PrUMG
	9EaFyzwmK0+UnIVepFY6fYUXOV+Yq2+2lffRbBvfEXplndz1YBBrraIosHb4gSHvep+VEZKIFN9
	Tbklbr/ytr0vKLx4hFL1leThjAP3Q6HZat5yicfw729v5PwPcWieGl6hSBFwQZkXAdUl4gVrZBZ
	eN3eX3bB77v5ZPAoIBWIMSFtuXWf6bcOiMggUe23FIIMzvoxgKq98ZmzgSGjmWAzT+xxZy4/FMz
	GhzxzGU51XfEhhFPTTB7daC0vjyTv5WcIWfC9SeIZk6cVPxRKFn/ZRcQ4vVGvGUx208Cnc=
X-Received: by 2002:a05:6512:3e14:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c512836a2fmr2809024e87.6.1797274594709; Mon, 14 Dec 2026
 10:56:34 -0800 (PST)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123171042.62348-2-ardb@kernel.org> <CANiq72mwRwpeDMNjC4z+n9sUvEznJ15U0-cauTyUm_exjDVeXQ@mail.gmail.com>
In-Reply-To: <CANiq72mwRwpeDMNjC4z+n9sUvEznJ15U0-cauTyUm_exjDVeXQ@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 19:56:22 +0100
X-Gm-Features: Aa3M54qatWiCVwu-U_yXnVZ1CQqjbomB1lkOtsQO-NjEPy9LJX3V04jTHz8HpsE
Message-ID: <CANiq72nrEy29arR_Nkwccv+ekkrH9kvrqUmY5rJSWV5g9XM3rg@mail.gmail.com>
Subject: Re: [PATCH] rust: Omit visibility pragma when calling bindgen
To: Ard Biesheuvel <ardb@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-efi@vger.kernel.org, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:26=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> I added both as `Link:`s.

This last bit didn't happen, but it doesn't matter, the links are here
which is linked too from the commit.

Cheers,
Miguel
