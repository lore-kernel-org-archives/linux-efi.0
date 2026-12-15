Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328517;
	b=W+tl6iEGkKFr9Ri02Fbr22zbA56eSv/B0NYp44pM7W/jy1I1oDS55P/i3s7UI15UMEph
	 n6E9owULKMSi4VV10GogMY15mlHIQzNSYAkr9Bk8uZxT7zdLYJAWmlsZnOWhBhGHboiZy
	 ZArFn1t+saDqtBHsYuGJ5aBFq7qXbWfSnXgFOUzO32jK7021dQby3p1aFoUZTLBS4mibP
	 Ozw8rSAy83WH9PnQc2eZg1VfGiDjbhNbDvm8Yg6yl4PppxqyAMXb8Voyh9IFOnKeeaA+c
	 ud7xo0FQWat3c/zD9M/TSc3ZTuIVqx+4BvW8AlM5F6SO4UOIlDRBgr+bxcFrulSnlVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328517;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=ALGHt4ITRXY/R8lIDMhOb2/2yI0RnWg+oJQ0oVs/0Wg=;
	b=iJMe72s8RebJ+M+9PKi0FRzscoWXOKEGu/ZW+nLP+fopWKhXnAQKR/9u6kF29UFw900q
	 IrpAvt6IycL5CWkoixcgnZxSJE8ufCF3/x2aE8AJ7jcD2xbJYq+GlfvKA4oT784FGAKJe
	 vJEv0mOlE0sIMrup8fDXTdrwSP8XQ2jySDCA9X/ASidcZWIidZ2Eni8xVokKl1cGjYaVA
	 xKu2BaTXXaGaJnLlcZCacmN8D49CvMUkM1JVMIXV+J0r9QUXdDQbV0MpDweC2qZ4PoETD
	 GQYU/+V0miQ8to1XOooJEU7mNL11aKITZ4IwFDqIZALuDn43t3w3gsIPtO5KzBetPAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xksm7Fur;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pIrVqr5D;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xksm7Fur;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pIrVqr5D;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DAA606A33C;
	Tue, 15 Dec 2026 09:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2DAA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xksm7Fur;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pIrVqr5D;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xksm7Fur;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pIrVqr5D
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 34E671F799;
	Tue, 15 Dec 2026 09:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797328515; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ALGHt4ITRXY/R8lIDMhOb2/2yI0RnWg+oJQ0oVs/0Wg=;
	b=xksm7FurW7NTJwUGBer9UzN62OGOjZFlNu58bNv8U3InrbYr2S+3w8A5uwMiPH5bVNfCms
	H0LGM42djMaFrtg/EKT7ZmYgwMybgHwEKD59+doXUWNbW4u49aluZPGJJFg4UPerB/M/zC
	94gry+Sv6S8w/IYHWRssR/31NkGmS2I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797328515;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ALGHt4ITRXY/R8lIDMhOb2/2yI0RnWg+oJQ0oVs/0Wg=;
	b=pIrVqr5DjSt8EM8mJfh2tN2gftlW074J/xXIvmp97k2z+3TakfNZc/d2zeosgOy1QqqI6F
	T4+An4CQ1snp+YBQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=xksm7Fur;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=pIrVqr5D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797328515; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ALGHt4ITRXY/R8lIDMhOb2/2yI0RnWg+oJQ0oVs/0Wg=;
	b=xksm7FurW7NTJwUGBer9UzN62OGOjZFlNu58bNv8U3InrbYr2S+3w8A5uwMiPH5bVNfCms
	H0LGM42djMaFrtg/EKT7ZmYgwMybgHwEKD59+doXUWNbW4u49aluZPGJJFg4UPerB/M/zC
	94gry+Sv6S8w/IYHWRssR/31NkGmS2I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797328515;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ALGHt4ITRXY/R8lIDMhOb2/2yI0RnWg+oJQ0oVs/0Wg=;
	b=pIrVqr5DjSt8EM8mJfh2tN2gftlW074J/xXIvmp97k2z+3TakfNZc/d2zeosgOy1QqqI6F
	T4+An4CQ1snp+YBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1B3F813408;
	Tue, 15 Dec 2026 09:55:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id OcEDAIEOIWsRQAAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Tue, 15 Dec 2026 09:55:13 +0000
Date: Tue, 15 Dec 2026 09:55:11 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Kees Cook <kees@kernel.org>
Cc: Chris Mason <mason@kernel.org>, akpm@linux-foundation.org, 
	david@kernel.org, ljs@kernel.org, linux-mm@kvack.org, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, surenb@google.com, mhocko@suse.com, 
	jannh@google.com, shakeel.butt@linux.dev, oleg@redhat.com, peterz@infradead.org, 
	mingo@redhat.com, juri.lelli@redhat.com, vincent.guittot@linaro.org, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, ning.sun@intel.com, 
	ardb@kernel.org, ilias.apalodimas@linaro.org, tboot-devel@lists.sourceforge.net, 
	linux-efi@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <ayEOMdGBVMyJO97P@pedro-suse.tail5790ac.ts.net>
References: <20261209214808.21440-1-mason@kernel.org>
 <202612142045.45B97A1B0@keescook>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <202612142045.45B97A1B0@keescook>
X-Rspamd-Queue-Id: 34E671F799
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[36];
	MISSING_XM_UA(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	R_RATELIMIT(0.00)[to_ip_from(RLziudqfrzo6b7hzgpxksh1d9i)];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -13.51

On Mon, Dec 14, 2026 at 08:46:51PM -0800, Kees Cook wrote:
> On Wed, Dec 09, 2026 at 05:00:14PM -0500, Chris Mason wrote:
> > Once an mm_struct has more than 2^32 references, mmdrop() frees it
> > while it's still in use.
> > 
> > mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> > Files like /proc/<pid>/mem hold a reference to the mm while open:
> > 
> >     open 2^32 such files
> >       proc_mem_open()
> >         mmgrab()               /* mm_count wraps back to 1 */
> >     close one of them
> >       mem_release()
> >         mmdrop()               /* mm_count drops to 0 */
> >           __mmdrop()           /* frees the mm while it's in use */
> > 
> > The fix used here is to widen mm_count to 64 bits on 64-bit kernels.
> 
> If we gain another such 64-bit user, perhaps we need refcount_long_t?

At what point do we just saturate refcounts? refcount_t should already handle
this correctly, and take it from a UAF to just a simple DoS by memory
exhaustion (eventually).

-- 
Pedro
