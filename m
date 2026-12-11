Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996525;
	b=PZ46KYg8dsFfYLuXxICmL+Kbv6xEs4U/Zd3smpo3/QffYNX8b4+PRgUg8pjxRl595z9I
	 8hL3GDZ5BP0JoMI8VmgzatEBqoxRhbdMxrPmlNKvmfUPxw9gGQr0zQOqC47vaRsPq5hSQ
	 ro8M5dC3oV4o492QuPR1k2e3pBByWcVRfPzEyG42KOJCoHjh9awaWat7N63Dep7KRtgLq
	 e6cLXDqzZ5PRImit/VCZOqa1n6u+2VpnlzqD7GoR6AlMvVPlHrnIysg+0f8jUvEU1M1YJ
	 oKGfvhVsJ2iOogbZyKqJNJACfGcO5XnPUKScH9t1l5IasW2i+hx7boNdIQZI7qIhrMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996525;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=jsDaxFihb+suqzoLQd/TkIYgRQG1gZ7oKS+BNjMqQsE=;
	b=l1sF9Ynb8aTt8aiMNZIKs6685BMg3F+kseJKCGa0wSHJp97zTh6MIfoJ7t5fOdRl9+gB
	 2DkxmeFQ+bLwhJiaYv9NqijCtMFg9glQBl6Lr1x5O0JR5fHFTKB7X1Voc57E7Yb1h2pR3
	 Of38eLa408t/76/Irov57bPnahi2XS46BmkpI2uCU3cWlyivLJfiJJRd+/NifmkLI55Yl
	 qlc0Jwd/OiOHubIPQf/siCOSWyn34ddvjbKVYhhbNsxNw5X7fHkBeFFehAojUyNiunfIN
	 HTp7Kha/pd/LGUPE4+VrktjwDTDKQ+IxTY0C9oaLq3TyYJTlbThtgzf8iummEknMoBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5ZuXYh3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F74606A336;
	Fri, 11 Dec 2026 13:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5ZuXYh3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80ECF1F0092B;
	Fri, 11 Dec 2026 13:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996525;
	bh=jsDaxFihb+suqzoLQd/TkIYgRQG1gZ7oKS+BNjMqQsE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=C5ZuXYh3PsnTumLEhqZfMZwfY3hc1I9REp6uJv+cexyQJLElXd3QL6+irq0m6Nndu
	 VmB9S3E0g5trQDuBu+4f/wVK/NaKvYmFrXIh0CXS4k9C5d4M8qp+g9dJfIIQHe4xSf
	 FzUSGo2el1089aBMjfdT2wBVRjKKa6ZXjLBbI499vl3m9KZmUdkCYJIsmRMYLi3Bgd
	 oHjHpthBcSX/fO42TtluPdFkFWEt/+HQGIlpltzU36ZuCB7xW/I0npdhgjdUwDHuAn
	 wSudwLULH+5/4LeG9wKhDyQ/nFN0YuuZ33QynaFhtdNF34HfoZTdwKfxktGDxwct3V
	 pt5uQwlrOjxqg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id CB193198003A;
	Fri, 11 Dec 2026 08:42:02 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 08:42:02 -0500
X-ME-Sender: <xms:p_0ba6RXSAV3ocrGPG7F36vNt0lVR7YEDVAzVMP0Us_6vzqSw_s1hA>
    <xme:p_0ba6l8SR102FdYjk0pTxyDjUOy1UYF-6RYZ47SvONYq1J4G8TrOYybF3E1yGD_q
    rldZS6vcSesYhUNaCDw9DjsYTg7Qi5Is-uo1Q3m520SD7X96vvUkHui>
X-ME-Proxy-Cause: dmFkZTE9wePEdGuHu+AOKAoI8h+1lEwmKfjq4fHYc8h6FWATEFYAHv0jfOtQOZ4DwSYf3D
    0DjLUm33vdf84+hUZ4pkqHjDb6WNqWh0Q6QMJq4NBbkIaYVFMS1PrkekSs1tUjkS56qlOZ
    asqA/x/Ea83o6gGfMm4qyPrG6hIU6aqgif1azmb+So4rSis+F1wGhWtCHT6CdX5ZsgZg6q
    eilcXojiC+aP0YZ/JZgtM5wqSbjBBFD8glAlIzc0+rQdAV5xFbIM3RCKjowwFr0zpBl2jY
    KoxM4paSwQG7VikbgEmXoatl5QMdD7qfut9hbayD1OoDXiYURVjPM4rSMVifqqRF5lnWlw
    7GxF+ycK+/lvVDspjDdgvjqLzMMhzW81bTvKH7y9zquZDTGh15MwdapW2CtQ480JV+aE9/
    Q7dV1fOYve9WHS1awuSowH/L0CSvVtDBHBlwAnDhR6Z58E1PsW2UAQpieH94hEu1OmJMws
    a7+MbQdmHKn7eY3hwqO1cHYfvedqyYA3N53OCQxgoZHpmZNqJ+YdhozI1wFSgbcYJo6JuR
    MRD7zAPLdxmk5ItdouQMG+zMuOQBBhfCP5ksO/pHedkBcZTt1f7Ltu5lDVkHSkqM8kamfM
    qhobYt/fJwgqW/GAidJzcRsyPLRxj20AETfwJGUyQhCtAmEhmAWtyiWLVQ0Q
X-ME-Proxy: <xmx:qv0ba0Y4VPSLlmsLO3qFvcxiENVkiddYYLlyhH0m3qxUo8YySmAn8A>
    <xmx:qv0ba-XeHdseoixjFIFheql_3hhjK07OxpeJ-p28c5-7onOWrIDJ9w>
    <xmx:qv0ba7AYwGZ2X4Y9J_m1kMWLJ6FCa7yFXrrbLmjz-w7SWf-xKhjixQ>
    <xmx:qv0bayITHBn0ogbHYQOejuFI3SKvRbZD1kMSICK9amxMLMriwV2Cag>
    <xmx:qv0baxuBDmA-NtNThdYw1h0RxC5iJE6F4vM2IGaOvJsV2yko9yJGQmf2>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E2155F80093; Fri, 11 Dec 2026 08:41:59 -0500 (EST)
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
Date: Fri, 11 Dec 2026 14:41:39 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>
Cc: rust-for-linux@vger.kernel.org, linux-efi@vger.kernel.org,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 "Benno Lossin" <lossin@kernel.org>,
 "Andreas Hindborg" <a.hindborg@kernel.org>,
 "Alice Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>,
 "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Message-Id: <f5bb9a4e-2579-485c-a216-cb622d130253@app.fastmail.com>
In-Reply-To: 
 <CANiq72knULRii8=wmw-479P2n9N2Eqgmkw43buecFeGPJ8S_jg@mail.gmail.com>
References: <20261123171042.62348-2-ardb@kernel.org>
 <CANiq72knULRii8=wmw-479P2n9N2Eqgmkw43buecFeGPJ8S_jg@mail.gmail.com>
Subject: Re: [PATCH] rust: Omit visibility pragma when calling bindgen
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


On Fri, 11 Dec 2026, at 14:12, Miguel Ojeda wrote:
> On Mon, Nov 23, 2026 at 6:11=E2=80=AFPM Ard Biesheuvel <ardb@kernel.or=
g> wrote:
>>
>> bindgen is used to create Rust FFI definitions from Linux kernel
>> headers, so that Rust code can call into C code.
>>
>> bindgen is a generic tool that is typically used on C library headers=
 in
>> user space, where hidden ELF symbols are never part of the public
>> library API, and therefore ignored.
>>
>> The situation in the kernel is different: hidden visibility is used w=
hen
>> using PIC codegen, to force the compiler to omit GOT slots for
>> references to symbols with global linkage (and to allow the "i" inline
>> asm constraint to be used with global objects).
>>
>> So withhold the #pragma when __BINDGEN__ is defined, so that bindgen
>> does not disregard the kernel's hidden symbols.
>>
>> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
>
> Ard: I guess you meant for this to go through `rust-next` given the
> title, so I will pick it, but if you were planning to send it via e.g.
> efi or tip or akpm, please let me know, thanks!
>
> (Cc'ing the team in case someone more wants to take a look.)
>

Hi,

Yes, please pick it up. This is not currently an issue, but it results
in very confusing errors when you do hit it, so best to have it in.

--=20
Ard.



