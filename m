Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298131;
	b=LuFg30fOJS0s7hjIyWvdXM+bOQHyc+Dmk2f/6fjefDgeBKQ0xVYZ+HjP6l4k7f1OpxMg
	 uw7BFcHqFXLs13KaNssSJqRAK4++PRe5I1xNYJbWmQQVIg+JablbAturvZ/MCWKeS+4eo
	 NbmKSmUqQYHbgNFDZ4qF/0MRCy86+09n69396SPSZBI98joyYTS6r+KzY7E0ci3ykg/1d
	 pYu4/xXEhsfzG7HpVJqORr5SVrl6POL825N5NFFrEKLLoMTXwQCHn1nNuSQjLfm6Xq4EQ
	 scTfn9cW9YOyAptdF4w/0onAPvQs9Gg35RRs+wqLi8T1M+kmLdzTr5MvixYYaJiCujQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298131;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nNw86f0FHiEE0bONuwJtub5+RVXBPgsNLoUpW2ERZ70=;
	b=XAcW0zInlWENiLLTVq7W3y8btrtyBb1QMoN1q73Tklpn3HiFHtNVVU5OmuiqOFh9bObZ
	 sOezwD3ofiOU95fZI01N6btLoFi4gA5PFbMZ3T0ENroYIXFacRO2Tg4eeR0KjFw7XT5XQ
	 QctQru0Kk4Cu/rGsQLoAw1Ai/Wyd+YY4gbU9YYe0lAFxnBbeb+6Aj9f1FrZZEipsQCwl9
	 LEjK9Wysf3NpHlbkqFOEEZzoVK7+GfRHpyewfo4ucfSDJa3G3dHqwAJxjSbpiwB/XKRW9
	 JobDStMs6m199mr19UBzkpqoyBxzw3JBcMdnaYobOeI1FnzbQoFS/v1BLgKAhsihwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSkQD5R+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318CB606A33D
	for <linux-efi@vger.kernel.org>; Thu,  3 Dec 2026 11:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSkQD5R+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE19C1F00923
	for <linux-efi@vger.kernel.org>; Thu,  3 Dec 2026 11:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298130;
	bh=nNw86f0FHiEE0bONuwJtub5+RVXBPgsNLoUpW2ERZ70=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jSkQD5R+4bQMUlNpQ0pJshIqxCQpQkyLV9xkAgTJAPvtUcizztT0lRXvTfrJxqagz
	 vji7H+OrC+1Mxb7jUtOEAWpiDq7AmvATgecvitnn3sZqjVMQ3QVpW1hFGdgFFcKY0y
	 k/okVnEX03sCsYStnR/tAnCMStiL1xn5vTPYCgz81RraN5xZX0XIIoHTUEd9ySaYpp
	 qsGIbZu/JXDGK0AnEVsDYfxqVAui3VHfLSzo95gZUwpMQ7l2pN/mQbM/ARgrY/hdLM
	 SR4NlhyXrrYDXwV4eTQSy+dOHtCLlgtWv8IZ4uIQ3GnwpVE3/rgvGtzmCtLpD8IgpG
	 ETpNQgnrAlKuw==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3afebb70b8dso12094551fa.0
        for <linux-efi@vger.kernel.org>; Thu, 03 Dec 2026 03:42:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHae9Eif+zX571kMrJ9C13xJ6fOo5uNz+XNBB2vuDhneSWv982D1a89uOdi8LiZD7r0u3mpP7GEy7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EzAAFxpkoezUJ3MeIdITUJldT/Lnh8wndElG9IhfTznovYpYF
	Zj/WaO777r8xyuIK+xXiCO2wydAg1Q0isKPn/OIyMaG7dyQHCIqVEVa2Ghz1HGM9owz7QHRcxNw
	Rb2IHAR7cFWGC+v335IqkA2yhlHENVDI=
X-Received: by 2002:a05:6512:2313:b0:5c1:a403:60f with SMTP id
 2adb3069b0e04-5c1bc802107mr14362204e87.39.1796298129182; Thu, 03 Dec 2026
 03:42:09 -0800 (PST)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGyO31sRCoq3LXVAM2fMbQR5HUv5X0_g+NMW3poOEVqc2h9=4g@mail.gmail.com>
 <2026-12-01-1-daily-reply-0028@kernel.org> <CAGyO31viq_3Eh1hq_4EEOL24WHZNomH8P=9HojzSoJbVdpBZGA@mail.gmail.com>
 <CAGyO31s6PVLZsAKZZVnAGEO43bYY9T6phmVizAz3_t3uiwK6fw@mail.gmail.com>
In-Reply-To: <CAGyO31s6PVLZsAKZZVnAGEO43bYY9T6phmVizAz3_t3uiwK6fw@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 3 Dec 2026 12:41:56 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gTmDTNnRTaqH_v=KQQwHZB7AP6scRCA2HTA=5CCZGgMw@mail.gmail.com>
X-Gm-Features: Aa3M54pG3fP4NmW7vpJvgDEmBZGmSVTzoPNL1uS5PcIk71l_IzdH9K1MnhF3Fxc
Message-ID: <CAJZ5v0gTmDTNnRTaqH_v=KQQwHZB7AP6scRCA2HTA=5CCZGgMw@mail.gmail.com>
Subject: Re: [REGRESSION] linux 7.3.6 adds +8.03s stall before start_kernel()
 / first printk on MSI Modern 15 H AI C1MG (worked in 7.3.5)
To: V SS KARTHIK <vsskartheek@gmail.com>
Cc: Sasha Levin <sashal@kernel.org>, Greg KH <gregkh@linuxfoundation.org>, 
	linux-efi@vger.kernel.org, stable@vger.kernel.org, x86@kernel.org, 
	regressions@lists.linux.dev, rafael@kernel.org, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:27=E2=80=AFAM V SS KARTHIK <vsskartheek@gmail.com>=
 wrote:
>
> Hi all,
> The full dmesg report is attached below.

Did you apply b91ad39f29ce on top of 7.3.6 as Sasha asked?

If so, please send a boot log from the same kernel with dyndbg=3D"file
device_pm.c +p" in the command line.

> On Wed, Dec 2, 2026 at 9:03=E2=80=AFPM V SS KARTHIK <vsskartheek@gmail.co=
m> wrote:
> >
> > Hi Sasha,
> > I will look into it
> >
> > Thanks
> > Karthik
> >
> > On Wed, Dec 2, 2026 at 7:19=E2=80=AFPM Sasha Levin <sashal@kernel.org> =
wrote:
> > >
> > > > git bisect between v7.3.5 and v7.3.6 points to:
> > > >
> > > >   d201427d0319 ("ACPI: scan: Stop calling acpi_bus_init_power() ear=
ly")
> > > >   (upstream 2f4ddf2bd1ba)
> > >
> > > b91ad39f29ce ("ACPI: PM: Avoid initializing power management for abse=
nt
> > > devices") is a fix for the commit you bisected to, and it is queued f=
or
> > > the next 7.3.y release. Could you test it on top of 7.3.6?
> > >
> > > If the delay is still there with it, please send the full dmesg of a
> > > boot with initcall_debug (the journal log doesn't show where the 8
> > > seconds go), and try mainline as well.
> > >
> > > Adding Rafael and linux-acpi.
> > >
> > > --
> > > Thanks,
> > > Sasha
