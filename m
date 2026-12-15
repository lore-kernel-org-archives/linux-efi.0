Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323908;
	b=NAGge7qOPDEihdAvy7oeqOeYgtMcAk0RcT7iuHv7FFUkZuE/WsWuuS2Sy3AmrNKGdSQ+
	 zIG25CQ7INmjbJl8VgyxJpu998Rmjsa04C3xxBq/kFfcCVw/DcofgRPEBFr4fgEg6MJub
	 7SBNs/McvwgK0g4ZGdOWbE3mjO1ymOET4rfuEo8jEauEEZyBxpaEiO6CnJ1UyK7v7/FXf
	 nKcQT5jBeRWNCVFBz3j4h3922JpPZGp6Eqy5pElVpr0QxcSOFezXhXHA/yQF60RingJti
	 Jxap/VHZ9Ok4vZBYaYnqV46lA8mycdwxmqCPCn+nEtBsBytiLjG1VXElm5oZzd1QHNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323908;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=foMmr1HHshuAlp+OWObOl3Vbnxi4tiMKJ2pdt0vg00o=;
	b=xFGaWh24VjY5PGEb/vZYWvrxr3tehn5QkH61Ak1ns96xzBssnFdhnnjqrDv5jbI8j6jm
	 kkpVo166IvO5Gou6GApTDaAX0kQkl2zchLgF+V6LUzD5pAZ1PWCAxZzmmwWIcFSSW6yDW
	 BaDv5Jsf8UUrChO/lL2mPULMVOvG3Vt3fTgKAkkLcv1p+rgjYO3FPhxc0mv/lvNeqwqw3
	 49DUU3bjXxwkv+tibweRHAyQQ6ix2UiijdZzMDIsdJITgyMSqLpenfvNYZcXGELeKHqF3
	 kI8DkjRUu/X76zLDUbV4lBxxVdbVHvvpDrCZSpmCNtuIiiwhzQXNal24FZy17RR7vXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqjCXIkM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42682606A31D
	for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 08:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqjCXIkM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789081F01565;
	Tue, 15 Dec 2026 08:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323908;
	bh=foMmr1HHshuAlp+OWObOl3Vbnxi4tiMKJ2pdt0vg00o=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=kqjCXIkMSf3wBq2ANvHRybyfxLkis9rf1bR9M81qmec3wmWAX8WeHhVQartoDMMAS
	 tXGQY06VWIcZCY/41YOcZZ05F9HeaAoNbS9YB7IgL8YQuJ2tvVvAbEyJZ7nLLQfpf5
	 P9zWsxH5yPbN60KIaBIjz6doH/4wQ+hOfKl+wGkH8YSjcQyY0zdPzILNgK0zFWJKV6
	 Db063KsqJzLxnqRKa2WBNdygHOGirWR4kAEZib1YRDc56IHaR8Vx1vUWt0DBmn7gHZ
	 9hj0/9Q9IjdAojINOL2z5dI3XxrgPiuVkvqND3bx7MaZqYR7mlRwzzPu+SEFtcyHaF
	 3iGnkkrQveNRA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 9EB02198004A;
	Tue, 15 Dec 2026 03:38:25 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 15 Dec 2026 03:38:25 -0500
X-ME-Sender: <xms:gPwgaxpt_pjERSCW3VanL5i1TeZCFipMJNUa0bv7zspNi7vJsv84tA>
    <xme:gPwga-ej4LX1zg6NQbVjFAU5CF2un7-ujdwCHOgbyrOl1J7XPcJIUhTFURcP5rxnB
    pWLxbf8WXHJscfygC1DbV29Uu9czAoPf1qclP95dmh6ELscIboLUCWV>
X-ME-Proxy-Cause: dmFkZTF+s3lV43hm6e5QzY/jkifNL+h/kyp8CwZBxKre1qgceTwW6pqCPoVP6EaMw5ZITV
    Y3/4sGqAskVVs2hSstTthCLws+SOsaql2ThQ5dyrXr53sY4UdgeszEE7k/IKSW28KSRLe/
    MKrJLIADkHgaveBsuJ8TeZpZP1rNgXSNFpNAAHOqoDJc96JshXlSw74iM4U0bIulGQ8LJ5
    SJKzJqI8Vdhas+l0zfT5YLM4mngYtHIzFmxAXXZj4YYg0Aniu/ijxyFIRD9EttZl7ZtW0H
    3kQ6VGB2CdStfffWJwM6H71GsVl1eHDQfIw3dGa9zkG9zrSs06AIteJ5lI52lX9WGJeqqP
    w8VoFOHtI6PgKSEVGpyWev18Ba7gGhIhwPUNayOtWV/u3LiGrwUqMaAOHc4xDzMI8AuGPw
    P7w0COruqm4+wC/pJYtSSF00w28zMCastKCeIBaMOtx1Nl7/4L3KOLT30MD0DnwPMa76/F
    /kWQ7rDpYNb4b6PQkOHG4sH1WDxv3wvfd8KbgE5sH+BV67qSQ6759oUOsHUIwgNLHWooxX
    wyh6mlChxEJOXVl8gLsYlAK2NU2IKd90YwWtUhP9wFLMMPqhs6IxVuYkSTxRnIhxL673iH
    hX1S9izjCLRgezoAkTAPVFT1PSsk+f/ZKMwANd+GSDRWveHQq0Ir3ixSov+A
X-ME-Proxy: <xmx:gfwga0qbdvl_P0qfNHN8v_29TM3d38__caZppEIG_bBccYi6pg25CQ>
    <xmx:gfwga1m5bKqqxdYftD3q2MxRSwQ53fNuzTka2oNngYHrVHf3HrWyug>
    <xmx:gfwga4NX5VhYo_Y0qyY1_48ErU6a6pz_Brf1xZ10XIhDSyq9z2soOA>
    <xmx:gfwgaxP51yv1RYyVJ39xVV6jW56Pp5SJMCOudFdC6qkGAMGVLwpM9A>
    <xmx:gfwgaxj7g7e6MiWXwnpI7pacfRxchtIJij7mKtPvcgh9MZIofeZAsJ8J>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 24019F8009A; Tue, 15 Dec 2026 03:38:24 -0500 (EST)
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
Date: Tue, 15 Dec 2026 09:38:03 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Sebastian Mayr" <me@smayr.name>
Cc: "Ilias Apalodimas" <ilias.apalodimas@linaro.org>, x86@kernel.org,
 "Kees Cook" <kees@kernel.org>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <12e910ed-f3a2-4fe1-acca-d90195133285@app.fastmail.com>
In-Reply-To: <20261215080429.69849-1-me@smayr.name>
References: <20261128231650.20941-1-me@smayr.name>
 <20261215080429.69849-1-me@smayr.name>
Subject: Re: [PATCH] x86/efistub: Avoid placing the kernel in MTRR-uncached RAM
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Tue, 15 Dec 2026, at 09:04, Sebastian Mayr wrote:
> Hi Ard,
>
> Gentle ping before the holidays in case this got missed. Anything I can
> do to make this easier to review?
>

Apologies, I had a reply prepared but I never sent it out.

--------------8<----------------

Given that disabling physical KASLR (but not virtual KASLR) fixes the
issue for this particular platform, and the fact that disabling that
appears to be necessary on other systems too, for different reasons,
I'd prefer to just add a DMI quirk that disables physical KASLR on
all listed systems.

The code is already there, in apple_match_product_name(). Just break
that out into a helper, and add another helper that checks all the
reasons why physical KASLR may need to be enabled (do the latter first
in a preparatory patch, and add the new condition based on the DMI
check in the second)


