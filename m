Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740860;
	b=gplorE70fuTRcplg+beZNCIWxU/0bulkN+cC+tZ60UCNJwmbnrCnjXzgXrCAnShxiNtf
	 MFJDFPVLloM1+fpiXkpmHqWaWGQXOtarF+10TLOyuI98mfI7iT01cyb8gZJxXAGZYnYn7
	 Rrskt95UdsBgPhShbDh9ux2mt1q/KAo9k+WtZ7YTtDMXTGjMmpodDiGfAhS3la5G/V7K3
	 0i1kTHW5wTdrzwzebkrGEhNSWSV92416GQ1FZq1wV/7wbJGn1AUhxs4gWe2I6g7TW8JOg
	 wNJ9BLFHr3Eua5TPOCSOmBY2urtE9WooN7NJ1SXCmE06x4yCR9BH/HG7As5gU+dZc4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740860;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=IUeyISoQWeub7tv520Yzo9qZqb66Gon4Ht0iaGS/Esc=;
	b=In2Jp69fH+03K0T8U/ziGAAax8CLLboa4YTPqRD2rDvWYVvQhet7xxt72Fz4Qpk3p2ol
	 7GkY7uixXylROcz2uX6C5fRf74mIoHFSpXH5dK3lzfJyrjjRmQpTezzMnajaAnvC9HmBq
	 yelrN5NioUdfoCB//GhXi6uoJA/RcIFeGKrvx9OpzoULZDD3T1I7qRzTo6dlCfEGkActl
	 0FzJOjXkGr5ADzK+6P81iTSJiSvCARIkw9ujW1qkX/dmloDk6UWYBunX571MsRcpiLh8L
	 lpM69PvN14VlCCeUEXckJlnpPepV6iA97QyW+r1MpStxfEUXxM46ZfGLKPyWZ5ptncw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=IJ1pA35A;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=IJ1pA35A;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38CC606A31D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 14:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F38CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=IJ1pA35A;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=IJ1pA35A
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id DAF251FE0E;
	Tue,  8 Dec 2026 14:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796740856; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IUeyISoQWeub7tv520Yzo9qZqb66Gon4Ht0iaGS/Esc=;
	b=IJ1pA35AD/S64YfE1kSrqQ7K2DcfKFPVQ8+bkioOC4djnUZcUYIHozuJfDM0Rdl0nJLLYY
	mECrh5YPrCVMk3SVFZ4QLxJMWPOJlDFkJjVoWKKPIbv9p4eOCV8m/ZKYAzkPcN1p4nnaUH
	1FtdPNRzuX78h+svbbO8KtQbu5mdsac=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=IJ1pA35A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796740856; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IUeyISoQWeub7tv520Yzo9qZqb66Gon4Ht0iaGS/Esc=;
	b=IJ1pA35AD/S64YfE1kSrqQ7K2DcfKFPVQ8+bkioOC4djnUZcUYIHozuJfDM0Rdl0nJLLYY
	mECrh5YPrCVMk3SVFZ4QLxJMWPOJlDFkJjVoWKKPIbv9p4eOCV8m/ZKYAzkPcN1p4nnaUH
	1FtdPNRzuX78h+svbbO8KtQbu5mdsac=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 96C14134C6;
	Tue,  8 Dec 2026 14:40:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id kSdyG/gWGGveMAAAD6G6ig
	(envelope-from <mwilck@suse.com>); Tue, 08 Dec 2026 14:40:56 +0000
Message-ID: <796577b2ba7d834d684ba5e130de5c7b59dfb551.camel@suse.com>
Subject: Re: [PATCH 5/7] multipath-tools: multipathc: print version string
 on startup
From: Martin Wilck <mwilck@suse.com>
To: Xose Vazquez Perez <xose.vazquez@gmail.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>, Ganesh Andhale	
 <gandhale@redhat.com>, Christophe Varoqui <christophe.varoqui@opensvc.com>,
  DM_DEVEL-ML <dm-devel@lists.linux.dev>
Date: Tue, 08 Dec 2026 15:40:56 +0100
In-Reply-To: <d8004481-982a-4af1-afcb-f02b5d5fffbd@gmail.com>
References: <20261125102605.82009-1-xose.vazquez@gmail.com>
	 <20261125102605.82009-6-xose.vazquez@gmail.com>
	 <d8004481-982a-4af1-afcb-f02b5d5fffbd@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Rspamd-Queue-Id: DAF251FE0E
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim,suse.com:email];
	TO_DN_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim,suse.com:email]
X-Spam-Score: -12.01

On Tue, 2026-12-08 at 13:08 +0100, Xose Vazquez Perez wrote:
>=20
> This patch slipped into the tip branch. And as agreed, it was not
> acceptable. Besides, Besides, Red Hat is working on a proper fix.

Ups. Thanks for the notification! Fixed.

Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
