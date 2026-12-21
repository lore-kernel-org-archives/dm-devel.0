Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822544;
	b=OuAbyVoGJG3aYSYV+Wxwb1LSTet6y3hnkS6ErcBXWfv3rCOwzfJFqJn3UcessTCoirMY
	 qtx9r0POjW2sqCzFGt9WSuXmYUUv6z/gnc3J/L50E/Gzw0Xa1P4E27vXRjngqO8xln/8U
	 AYP+yykuz1ALgvtqQlN3Aj4PSGtQwo9qP3Z7gz+DZiC1mSwMQMJ/mwAR+OCZEfk0XtF7D
	 oM+4LvUK4SSWizhjvvKowztah4rxlN3rKyfZV+kPsJ3I5mex7xO7QE6m2K5JgLusw9Z54
	 eS320AikK0idkZGwzI6pA1rs6CFtBwDOcriDHX5u+aqWMKwBpRr8ioulzzVmSkCE2LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822544;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=j+oTHamJAUZx/ynF1rMfqQgF7ugVDXB1vPOw25gLfzE=;
	b=sQ0Jox/raj7fRSJqe8Ud4AUjPawyOV5IPTaUaA4JbyGiDlBZfzn1CYCnlef0G5rRio7U
	 RyV1srMlHLxAtetHSDzjmlrhCScGVoPbq2l1Y6MtoO5TTlvydrhhWRjMF43To7T2HqeNs
	 l4ZKhFRIjAgVuE6LzX6DH5n1Bxds49eUDpVR7MKxxHEQZMQV0JvFOEUKYo5501i2uN9jo
	 JgHereoDHxVcNUGbqoMVyfhImlejzCZdcF4PIUaXT3Zv/Jnq3gAWQ2Ct0MWGFJvb7ngP7
	 qu21ApJhuSUvCeRZeUdbcpKlNVCGPdLv2bZD3J/V0npc7HNg48kZlWMyIpiZl6bgz4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cGcA572H;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9262D606A31A
	for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 03:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9262D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cGcA572H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797822542;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=j+oTHamJAUZx/ynF1rMfqQgF7ugVDXB1vPOw25gLfzE=;
	b=cGcA572HZqR18UCw0UJXgRhYHnlyR/df5+Gg35sudhkMu+5MZOragtRgmXuyoFc4ihHVmo
	ZX4n2e9cToxvCXqjRzBjNfD05l667RbdnXpjKssAPkOx7Adk3H+EYVltpYaNGFVNTHO0lG
	rvjW+Fz19jwR7LivHB2CdaMDOhu97/8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-350-LPIQ85ZrPdmhPzniKN4ODQ-1; Mon,
 21 Dec 2026 03:09:00 +0000
X-MC-Unique: LPIQ85ZrPdmhPzniKN4ODQ-1
X-Mimecast-MFC-AGG-ID: LPIQ85ZrPdmhPzniKN4ODQ_1797822539
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EBC711800355;
	Mon, 21 Dec 2026 03:08:58 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9F2C718004FC;
	Mon, 21 Dec 2026 03:08:58 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BL38vrY2977129
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 22:08:57 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BL38vrB2977128;
	Sun, 20 Dec 2026 22:08:57 -0500
Date: Sun, 20 Dec 2026 22:08:57 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Brian Bunker <brian@purestorage.com>
Cc: dm-devel@lists.linux.dev, Martin Wilck <mwilck@suse.com>,
        Christophe Varoqui <christophe.varoqui@opensvc.com>
Subject: Re: [PATCH v8 0/1] multipathd: recheck WWIDs of re-added paths with
 the device
Message-ID: <ayiYSXdwpeVPSpKi@redhat.com>
References: <20261217194952.61909-1-brian@purestorage.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261217194952.61909-1-brian@purestorage.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0SDayfDIuboVaKs-C7QxZisiyfisc8DyPBU6rDZ070Y_1797822539
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 17, 2026 at 11:49:51AM -0800, Brian Bunker wrote:
> During an array controller failover on an iSCSI host, multipathd
> briefly put a path to one LUN into the map of another LUN, and I/O
> meant for the first LUN landed on the second. See the v1 cover letter
> for the full sequence.
> 
> In short: a change uevent reported the wrong WWID for one path. The
> removal of the path from its map then blocked for 4.4 seconds while
> the map was suspended, and the re-add used that same, by then 4.4
> second old, uevent to put the path into the wrong map. The next
> INQUIRY on the path, 140 ms after the re-add, returned the correct
> WWID.
> 

Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>

